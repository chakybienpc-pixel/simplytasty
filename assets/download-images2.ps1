# Replaces duplicate photos with distinct free Pexels images, using IDs scraped from saved search pages.
$ErrorActionPreference = 'Stop'
$outDir = $PSScriptRoot
$dumpDir = "$env:USERPROFILE\.local\share\opencode\tool-output"

$searchFiles = @{
  'pancakes'           = 'tool_ff17b4c48001Va8Wd1OQ9tpTOL'
  'salad'              = 'tool_ff17c02970019Pp9m6QOWhVOl4'
  'pasta'              = 'tool_ff17c0399001eARC7UgjJ8al0w'
  'cake'               = 'tool_ff17c04e2001NWKtmuEUWUyJfR'
  'cheesecake'         = 'tool_ff17c0754001ff0027w3v2gKDl'
  'burrito'            = 'tool_ff17c061c001OcOeWSCporJoEf'
  'wings'              = 'tool_ff17c07cf001Ffa2mkZ05kdioU'
  'lemonade'           = 'tool_ff17c0811001ZtK3JswmG6IvC5'
  'icedtea'            = 'tool_ff17c08c8001G5BjLC4F7uAYIl'
  'matcha'             = 'tool_ff17c3cd8001wV5U0IOoqHQVHy'
  'friedrice'          = 'tool_ff17c3dd9001rz0jrk0u0nGM7l'
  'lemondessert'       = 'tool_ff17c41b6001pCQfxRWbbwM7SR'
  'creamychicken'      = 'tool_ff17c3fb5001AIWVzHefy8gQqh'
  'spread'             = 'tool_ff17c43de001PNWsc2opZWdt7s'
  'wrap'               = 'tool_ff17c45bb001QkgmIYVwCe4qJz'
  'appetizer'          = 'tool_ff17c44ab001mo260BS0jZAyxV'
  'berrybowl'          = 'tool_ff17c46db001CG9EUaOlKPMXVa'
}

$used = @(1640777, 376464, 566566, 1279330, 2097090, 1211887, 587686, 1435904, 1639557, 291528, 230325, 1126359, 2233729, 2338407, 5187444, 96974, 338713, 109275, 461198, 2092906, 1092730, 1059905, 1105323, 539451, 3298637, 1300983)

$ids = @{}
foreach ($k in $searchFiles.Keys) {
  $p = Join-Path $dumpDir $searchFiles[$k]
  if (Test-Path $p) {
    $c = Get-Content $p -Raw
    $ids[$k] = @([regex]::Matches($c, 'images\.pexels\.com/photos/(\d+)') | ForEach-Object { [int]$_.Groups[1].Value } | Where-Object { $used -notcontains $_ } | Select-Object -Unique)
  } else {
    $ids[$k] = @()
  }
}

$slots = @{
  'hero'                    = 'spread'
  'cat-breakfast'           = 'pancakes'
  'banana-oat-pancakes'     = 'pancakes'
  'cat-lunch'               = 'salad'
  'caprese-skewers'         = 'salad'
  'quinoa-veggie-bowl'      = 'berrybowl'
  'cat-dinner'              = 'pasta'
  'vegetable-fried-rice'    = 'friedrice'
  'chicken-stirfry'         = 'creamychicken'
  'creamy-tuscan-chicken'   = 'creamychicken'
  'cat-desserts'            = 'cake'
  'no-bake-cheesecake'      = 'cheesecake'
  'lemon-bars'              = 'lemondessert'
  'turkey-avocado-wrap'     = 'wrap'
  'cat-appetizers'          = 'appetizer'
  'cat-drinks'              = 'lemonade'
  'mango-iced-tea'          = 'icedtea'
  'iced-matcha-latte'       = 'matcha'
}

$ok = @(); $fail = @()
foreach ($slot in $slots.Keys) {
  $pool = $ids[$slots[$slot]]
  $found = $false
  foreach ($id in $pool) {
    if ($used -contains $id) { continue }
    $url = "https://images.pexels.com/photos/$id/pexels-photo-$id.jpeg?auto=compress&cs=tinysrgb&w=1200&h=800&fit=crop"
    $tmp = Join-Path $env:TEMP "px_$slot.jpg"
    try {
      Invoke-WebRequest -Uri $url -OutFile $tmp -UseBasicParsing -TimeoutSec 25
      $bytes = [System.IO.File]::ReadAllBytes($tmp)
      if ($bytes.Length -gt 20000 -and $bytes[0] -eq 0xFF -and $bytes[1] -eq 0xD8 -and $bytes[2] -eq 0xFF) {
        $used += $id
        Move-Item -Force $tmp (Join-Path $outDir ($slot + '.jpg'))
        $ok += $slot
        Write-Output "OK  $slot  (id $id, $([math]::Round($bytes.Length/1KB)) KB)"
        $found = $true
        break
      }
    } catch { }
  }
  if (-not $found) { $fail += $slot; Write-Output "FAIL $slot" }
}
Write-Output "---"
Write-Output "Réussites: $($ok.Count)  Échecs: $($fail.Count)"
if ($fail.Count) { Write-Output ("Échecs: " + ($fail -join ', ')) }
