# Downloads free food photos from Pexels (Pexels license: free for commercial use, no attribution required).
# Tries candidate IDs per slot; keeps first valid JPEG. Falls back to SVG placeholder if all fail.
$ErrorActionPreference = 'Stop'
$outDir = $PSScriptRoot

$slots = @{
  'hero'                 = @(1640777, 376464, 566566, 1279330)
  'about'                = @(2097090, 1211887, 376464, 1640777)
  'cat-breakfast'        = @(1640777, 376464, 2097090)
  'cat-lunch'            = @(1279330, 1059905, 1211887)
  'cat-dinner'           = @(587686, 1435904, 1639557)
  'cat-desserts'         = @(291528, 230325, 1126359)
  'cat-appetizers'       = @(2233729, 2338407, 5187444)
  'cat-drinks'           = @(96974, 338713, 109275)
  'pancakes'             = @(1640777, 376464, 2097090)
  'breakfast-burritos'   = @(461198, 2092906, 1211887)
  'caesar-salad'         = @(1279330, 1059905, 1211887)
  'tomato-soup'          = @(1092730, 1279330, 1059905)
  'baked-salmon'         = @(3298637, 1639557, 587686)
  'chicken-stirfry'      = @(587686, 1105323, 1279330)
  'chocolate-cookies'    = @(539451, 230325, 291528)
  'no-bake-cheesecake'   = @(291528, 230325, 1126359)
  'garlic-parmesan-wings'= @(2233729, 2338407, 5187444)
  'caprese-skewers'      = @(1279330, 1059905, 2092906)
  'strawberry-lemonade'  = @(96974, 338713, 109275)
  'mango-iced-tea'       = @(109275, 96974, 338713)
  'banana-oat-pancakes'  = @(1640777, 376464, 2097090)
  'berry-yogurt-parfait' = @(1300983, 338713, 1211887)
  'quinoa-veggie-bowl'   = @(1279330, 1059905, 1211887)
  'turkey-avocado-wrap'  = @(461198, 2092906, 1211887)
  'creamy-tuscan-chicken'= @(587686, 1435904, 1639557)
  'vegetable-fried-rice' = @(587686, 1105323, 1279330)
  'banana-bread'         = @(230325, 539451, 291528)
  'lemon-bars'           = @(230325, 291528, 539451)
  'spinach-artichoke-dip'= @(2338407, 2233729, 5187444)
  'loaded-nachos'        = @(5187444, 566566, 2338407)
  'watermelon-cooler'    = @(338713, 96974, 1300983)
  'iced-matcha-latte'    = @(109275, 96974, 338713)
}

$ok = @()
$fail = @()

foreach ($slot in $slots.Keys) {
  $found = $false
  foreach ($id in $slots[$slot]) {
    $url = "https://images.pexels.com/photos/$id/pexels-photo-$id.jpeg?auto=compress&cs=tinysrgb&w=1200&h=800&fit=crop"
    $tmp = Join-Path $env:TEMP "pexels_$slot.jpg"
    try {
      Invoke-WebRequest -Uri $url -OutFile $tmp -UseBasicParsing -TimeoutSec 25
      $bytes = [System.IO.File]::ReadAllBytes($tmp)
      if ($bytes.Length -gt 20000 -and $bytes[0] -eq 0xFF -and $bytes[1] -eq 0xD8 -and $bytes[2] -eq 0xFF) {
        $final = Join-Path $outDir ($slot + '.jpg')
        Move-Item -Force $tmp $final
        $ok += $slot
        Write-Output "OK  $slot  (id $id, $([math]::Round($bytes.Length/1KB)) KB)"
        $found = $true
        break
      }
    } catch { }
  }
  if (-not $found) { $fail += $slot; Write-Output "FAIL $slot  (placeholder SVG gardé)" }
}

Write-Output "---"
Write-Output "Réussites: $($ok.Count)  Échecs: $($fail.Count)"
if ($fail.Count) { Write-Output ("Échecs: " + ($fail -join ', ')) }
