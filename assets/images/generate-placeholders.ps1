# Generates food-themed SVG placeholder images for Simply Tasty.
# Re-run any time to regenerate all placeholders.
$ErrorActionPreference = 'Stop'

$outDir = $PSScriptRoot

function Emoji([int[]]$codePoints) {
  $sb = New-Object System.Text.StringBuilder
  foreach ($cp in $codePoints) {
    [void]$sb.Append([char]::ConvertFromUtf32($cp))
  }
  return $sb.ToString()
}

$images = @(
  @{ name = 'hero';               emoji = (Emoji 0x1F37D 0xFE0F); from = '#f3d9b8'; to = '#d97b4d' },
  @{ name = 'about';              emoji = (Emoji 0x1F469 0x200D 0x1F373); from = '#f7e6d3'; to = '#c96a3f' },
  @{ name = 'cat-breakfast';      emoji = (Emoji 0x1F95E); from = '#f7e3c0'; to = '#e09a4e' },
  @{ name = 'cat-lunch';          emoji = (Emoji 0x1F957); from = '#dceac9'; to = '#7fa05f' },
  @{ name = 'cat-dinner';         emoji = (Emoji 0x1F35D); from = '#f4d8c3'; to = '#c25f3c' },
  @{ name = 'cat-desserts';       emoji = (Emoji 0x1F370); from = '#f9e0dd'; to = '#d98a84' },
  @{ name = 'cat-appetizers';     emoji = (Emoji 0x1F9C0); from = '#f5e6c8'; to = '#c99a4e' },
  @{ name = 'cat-drinks';         emoji = (Emoji 0x1F379); from = '#d9eaf0'; to = '#5f9db0' },
  @{ name = 'pancakes';           emoji = (Emoji 0x1F95E); from = '#f7e3c0'; to = '#e09a4e' },
  @{ name = 'breakfast-burritos'; emoji = (Emoji 0x1F32F); from = '#efe3c3'; to = '#b08a4e' },
  @{ name = 'caesar-salad';       emoji = (Emoji 0x1F957); from = '#dceac9'; to = '#7fa05f' },
  @{ name = 'tomato-soup';        emoji = (Emoji 0x1F345); from = '#f4d5c3'; to = '#c25f3c' },
  @{ name = 'baked-salmon';       emoji = (Emoji 0x1F41F); from = '#f9e0c8'; to = '#d97a4e' },
  @{ name = 'chicken-stirfry';    emoji = (Emoji 0x1F35A); from = '#f5e6c8'; to = '#c99a4e' },
  @{ name = 'chocolate-cookies';  emoji = (Emoji 0x1F36A); from = '#ead9c0'; to = '#9c6b3d' },
  @{ name = 'no-bake-cheesecake'; emoji = (Emoji 0x1F370); from = '#f9e0dd'; to = '#d98a84' },
  @{ name = 'garlic-parmesan-wings'; emoji = (Emoji 0x1F357); from = '#f4d8c3'; to = '#c25f3c' },
  @{ name = 'caprese-skewers';    emoji = (Emoji 0x1F362); from = '#e6ead3'; to = '#8aa05f' },
  @{ name = 'strawberry-lemonade'; emoji = (Emoji 0x1F353); from = '#f9ded9'; to = '#d97a7a' },
  @{ name = 'mango-iced-tea';     emoji = (Emoji 0x1F96D); from = '#f9ecc4'; to = '#d9a83f' }
)

foreach ($img in $images) {
  $svg = @"
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 800" role="img" aria-label="Placeholder food image">
  <defs>
    <linearGradient id="g" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="$($img.from)"/>
      <stop offset="100%" stop-color="$($img.to)"/>
    </linearGradient>
  </defs>
  <rect width="600" height="800" fill="url(#g)"/>
  <circle cx="300" cy="360" r="150" fill="rgba(255,255,255,0.28)"/>
  <text x="300" y="385" font-size="72" text-anchor="middle" dominant-baseline="middle">$($img.emoji)</text>
  <text x="300" y="700" font-size="26" font-family="Georgia, serif" fill="rgba(255,255,255,0.95)" text-anchor="middle" font-weight="bold">Simply Tasty</text>
</svg>
"@
  $file = Join-Path $outDir ($img.name + '.svg')
  [System.IO.File]::WriteAllText($file, $svg, (New-Object System.Text.UTF8Encoding($true)))
  Write-Output "Generated $file"
}
