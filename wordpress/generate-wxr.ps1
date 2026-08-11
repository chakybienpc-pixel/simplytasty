# Generate a WordPress WXR import file (simplytasty-import.xml) from the 24 recipe pages.
# Run: powershell -File generate-wxr.ps1
$ErrorActionPreference = 'Stop'

$root   = 'C:\Users\Qiubralys\Documents\1234'
$recipesDir = Join-Path $root 'recipes'
$outDir = Join-Path $root 'wordpress'
$xmlPath = Join-Path $outDir 'simplytasty-import.xml'
$siteUrl = 'https://simplytasty.surge.sh'
$authorEmail = 'chakybienpc@gmail.com'

if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir | Out-Null }

function Get-ContentBetween($html, $open, $close) {
    $i = $html.IndexOf($open)
    if ($i -lt 0) { return $null }
    $i += $open.Length
    $j = $html.IndexOf($close, $i)
    if ($j -lt 0) { return $null }
    return $html.Substring($i, $j - $i)
}

function Get-JsonLd($html) {
    $open  = '<script type="application/ld+json">'
    $json  = Get-ContentBetween $html $open '</script>'
    if (-not $json) { return $null }
    return $json | ConvertFrom-Json
}

function Get-Meta($html, $name) {
    $m = [regex]::Match($html, '<meta name="' + $name + '" content="([^"]*)"')
    if ($m.Success) { return $m.Groups[1].Value }
    return ''
}

function Xml-Encode($s) {
    if ($null -eq $s) { return '' }
    return $s.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;')
}

function Html-From-Ld($ld, $imageUrl, $imageAlt) {
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.Append('<img src="' + $imageUrl + '" alt="' + (Xml-Encode $imageAlt) + '" class="alignnone size-large" />')
    [void]$sb.Append('<p>' + (Xml-Encode $ld.description) + '</p>')
    [void]$sb.Append('<p><strong>Category:</strong> ' + (Xml-Encode $ld.recipeCategory) + ' &middot; <strong>Cuisine:</strong> ' + (Xml-Encode $ld.recipeCuisine) + ' &middot; <strong>Total time:</strong> ' + (Xml-Encode $ld.totalTime) + ' &middot; <strong>Yield:</strong> ' + (Xml-Encode $ld.recipeYield) + '</p>')
    [void]$sb.Append('<h2>Ingredients</h2><ul>')
    foreach ($ing in $ld.recipeIngredient) { [void]$sb.Append('<li>' + (Xml-Encode $ing) + '</li>') }
    [void]$sb.Append('</ul><h2>Instructions</h2><ol>')
    foreach ($step in $ld.recipeInstructions) { [void]$sb.Append('<li>' + (Xml-Encode $step.text) + '</li>') }
    [void]$sb.Append('</ol><h2>Nutrition</h2><table border="0" cellpadding="4" cellspacing="0"><tbody>')
    $nut = $ld.nutrition
    if ($nut) {
        $rows = @(
            @('Calories', $nut.calories),
            @('Carbohydrates', $nut.carbohydrateContent),
            @('Protein', $nut.proteinContent),
            @('Fat', $nut.fatContent),
            @('Saturated Fat', $nut.saturatedFatContent),
            @('Cholesterol', $nut.cholesterolContent),
            @('Sodium', $nut.sodiumContent),
            @('Fiber', $nut.fiberContent),
            @('Sugar', $nut.sugarContent)
        )
        foreach ($r in $rows) {
            if ($r[1]) { [void]$sb.Append('<tr><td><strong>' + $r[0] + '</strong></td><td>' + (Xml-Encode $r[1]) + '</td></tr>') }
        }
    }
    [void]$sb.Append('</tbody></table>')
    [void]$sb.Append('<p><em>Nutrition information is an estimate and is provided for convenience only.</em></p>')
    return $sb.ToString()
}

$recipeFiles = Get-ChildItem -Path $recipesDir -Filter '*.html' | Sort-Object Name
$now = (Get-Date).ToUniversalTime().ToString('r')

$sb = New-Object System.Text.StringBuilder
[void]$sb.Append('<?xml version="1.0" encoding="UTF-8" ?>' + "`r`n")
[void]$sb.Append('<rss version="2.0" xmlns:excerpt="http://wordpress.org/export/1.2/excerpt/" xmlns:content="http://purl.org/rss/1.0/modules/content/" xmlns:wfw="http://wellformedweb.org/CommentAPI/" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:wp="http://wordpress.org/export/1.2/">' + "`r`n")
[void]$sb.Append('<channel>' + "`r`n")
[void]$sb.Append('  <title>Simply Tasty</title>' + "`r`n")
[void]$sb.Append('  <link>' + $siteUrl + '</link>' + "`r`n")
[void]$sb.Append('  <description>Delicious Recipes, Made Simple</description>' + "`r`n")
[void]$sb.Append('  <pubDate>' + $now + '</pubDate>' + "`r`n")
[void]$sb.Append('  <language>en-US</language>' + "`r`n")
[void]$sb.Append('  <wp:wxr_version>1.2</wp:wxr_version>' + "`r`n")
[void]$sb.Append('  <wp:base_site_url>' + $siteUrl + '</wp:base_site_url>' + "`r`n")
[void]$sb.Append('  <wp:base_blog_url>' + $siteUrl + '</wp:base_blog_url>' + "`r`n")
[void]$sb.Append('  <wp:author><wp:author_id>1</wp:author_id><wp:author_login><![CDATA[admin]]></wp:author_login><wp:author_email><![CDATA[' + $authorEmail + ']]></wp:author_email><wp:author_display_name><![CDATA[Simply Tasty]]></wp:author_display_name><wp:author_first_name><![CDATA[]]></wp:author_first_name><wp:author_last_name><![CDATA[]]></wp:author_last_name></wp:author>' + "`r`n")

$postId = 100
$dateIndex = 0
$startDate = Get-Date '2026-07-20'

foreach ($f in $recipeFiles) {
    $html = [System.IO.File]::ReadAllText($f.FullName)
    $ld = Get-JsonLd $html
    if (-not $ld) { Write-Host "NO JSON-LD: $($f.Name)"; continue }

    $slug = $f.BaseName
    $imageFile = [System.IO.Path]::GetFileName(($ld.image[0] -replace '.*/',''))
    $imageUrl = $siteUrl + '/assets/images/' + $imageFile
    $imageAlt = $ld.name + ' photo'
    $title = $ld.name
    $categoryNicename = ($ld.recipeCategory).ToLower() -replace '[^a-z0-9]+','-'
    $postDate = $startDate.AddDays($dateIndex).ToString('yyyy-MM-dd HH:mm:ss')
    $dateIndex++
    $description = Get-Meta $html 'description'
    $content = Html-From-Ld $ld $imageUrl $imageAlt

    # Attachment item (featured image)
    [void]$sb.Append('  <item>' + "`r`n")
    [void]$sb.Append('    <title>' + (Xml-Encode $title) + '</title>' + "`r`n")
    [void]$sb.Append('    <link>' + $siteUrl + '/?attachment_id=' + $postId + '</link>' + "`r`n")
    [void]$sb.Append('    <pubDate>' + ([DateTime]::ParseExact($postDate, 'yyyy-MM-dd HH:mm:ss', $null)).ToUniversalTime().ToString('r') + '</pubDate>' + "`r`n")
    [void]$sb.Append('    <dc:creator><![CDATA[admin]]></dc:creator>' + "`r`n")
    [void]$sb.Append('    <guid isPermaLink="false">' + $imageUrl + '</guid>' + "`r`n")
    [void]$sb.Append('    <description></description>' + "`r`n")
    [void]$sb.Append('    <content:encoded><![CDATA[]]></content:encoded>' + "`r`n")
    [void]$sb.Append('    <excerpt:encoded><![CDATA[]]></excerpt:encoded>' + "`r`n")
    [void]$sb.Append('    <wp:post_id>' + $postId + '</wp:post_id>' + "`r`n")
    [void]$sb.Append('    <wp:post_date><![CDATA[' + $postDate + ']]></wp:post_date>' + "`r`n")
    [void]$sb.Append('    <wp:post_date_gmt><![CDATA[' + $postDate + ']]></wp:post_date_gmt>' + "`r`n")
    [void]$sb.Append('    <wp:comment_status><![CDATA[open]]></wp:comment_status>' + "`r`n")
    [void]$sb.Append('    <wp:ping_status><![CDATA[open]]></wp:ping_status>' + "`r`n")
    [void]$sb.Append('    <wp:post_name><![CDATA[' + $slug + '-image]]></wp:post_name>' + "`r`n")
    [void]$sb.Append('    <wp:status><![CDATA[inherit]]></wp:status>' + "`r`n")
    [void]$sb.Append('    <wp:post_parent>0</wp:post_parent>' + "`r`n")
    [void]$sb.Append('    <wp:menu_order>0</wp:menu_order>' + "`r`n")
    [void]$sb.Append('    <wp:post_type><![CDATA[attachment]]></wp:post_type>' + "`r`n")
    [void]$sb.Append('    <wp:post_password><![CDATA[]]></wp:post_password>' + "`r`n")
    [void]$sb.Append('    <wp:is_sticky>0</wp:is_sticky>' + "`r`n")
    [void]$sb.Append('    <wp:attachment_url>' + $imageUrl + '</wp:attachment_url>' + "`r`n")
    [void]$sb.Append('  </item>' + "`r`n")
    $attachmentId = $postId
    $postId++

    # Post item
    [void]$sb.Append('  <item>' + "`r`n")
    [void]$sb.Append('    <title>' + (Xml-Encode $title) + '</title>' + "`r`n")
    [void]$sb.Append('    <link>' + $siteUrl + '/?p=' + $postId + '</link>' + "`r`n")
    [void]$sb.Append('    <pubDate>' + ([DateTime]::ParseExact($postDate, 'yyyy-MM-dd HH:mm:ss', $null)).ToUniversalTime().ToString('r') + '</pubDate>' + "`r`n")
    [void]$sb.Append('    <dc:creator><![CDATA[admin]]></dc:creator>' + "`r`n")
    [void]$sb.Append('    <guid isPermaLink="false">' + $siteUrl + '/?p=' + $postId + '</guid>' + "`r`n")
    [void]$sb.Append('    <description></description>' + "`r`n")
    [void]$sb.Append('    <content:encoded><![CDATA[' + $content + ']]></content:encoded>' + "`r`n")
    [void]$sb.Append('    <excerpt:encoded><![CDATA[' + (Xml-Encode $description) + ']]></excerpt:encoded>' + "`r`n")
    [void]$sb.Append('    <wp:post_id>' + $postId + '</wp:post_id>' + "`r`n")
    [void]$sb.Append('    <wp:post_date><![CDATA[' + $postDate + ']]></wp:post_date>' + "`r`n")
    [void]$sb.Append('    <wp:post_date_gmt><![CDATA[' + $postDate + ']]></wp:post_date_gmt>' + "`r`n")
    [void]$sb.Append('    <wp:comment_status><![CDATA[open]]></wp:comment_status>' + "`r`n")
    [void]$sb.Append('    <wp:ping_status><![CDATA[open]]></wp:ping_status>' + "`r`n")
    [void]$sb.Append('    <wp:post_name><![CDATA[' + $slug + ']]></wp:post_name>' + "`r`n")
    [void]$sb.Append('    <wp:status><![CDATA[publish]]></wp:status>' + "`r`n")
    [void]$sb.Append('    <wp:post_parent>0</wp:post_parent>' + "`r`n")
    [void]$sb.Append('    <wp:menu_order>0</wp:menu_order>' + "`r`n")
    [void]$sb.Append('    <wp:post_type><![CDATA[post]]></wp:post_type>' + "`r`n")
    [void]$sb.Append('    <wp:post_password><![CDATA[]]></wp:post_password>' + "`r`n")
    [void]$sb.Append('    <wp:is_sticky>0</wp:is_sticky>' + "`r`n")
    [void]$sb.Append('    <category domain="category" nicename="' + $categoryNicename + '"><![CDATA[' + $ld.recipeCategory + ']]></category>' + "`r`n")
    [void]$sb.Append('    <category domain="post_tag" nicename="recipes"><![CDATA[recipes]]></category>' + "`r`n")
    [void]$sb.Append('    <wp:postmeta><wp:meta_key><![CDATA[_thumbnail_id]]></wp:meta_key><wp:meta_value><![CDATA[' + $attachmentId + ']]></wp:meta_value></wp:postmeta>' + "`r`n")
    if ($description) {
        [void]$sb.Append('    <wp:postmeta><wp:meta_key><![CDATA[_yoast_wpseo_metadesc]]></wp:meta_key><wp:meta_value><![CDATA[' + $description + ']]></wp:meta_value></wp:postmeta>' + "`r`n")
    }
    [void]$sb.Append('  </item>' + "`r`n")
    $postId++
}

[void]$sb.Append('</channel>' + "`r`n")
[void]$sb.Append('</rss>' + "`r`n")

$utf8 = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($xmlPath, $sb.ToString(), $utf8)
Write-Host "WXR written: $xmlPath ($([Math]::Round((Get-Item $xmlPath).Length/1KB,1)) KB, $($recipeFiles.Count) recipes)"
