# Generates the 6 category pages for Simply Tasty.
$ErrorActionPreference = 'Stop'
$site = 'https://www.simplytasty.example'
$outDir = (Join-Path $PSScriptRoot '..') + '\categories'

$cards = @{
  'fluffy-buttermilk-pancakes.html'     = @{ title='Fluffy Buttermilk Pancakes';     img='pancakes.jpg';            tag='Breakfast';  time='25 min'; diff='Easy'   }
  'veggie-breakfast-burritos.html'      = @{ title='Veggie Breakfast Burritos';      img='breakfast-burritos.jpg';   tag='Breakfast';  time='25 min'; diff='Easy'   }
  'grilled-chicken-caesar-salad.html'   = @{ title='Grilled Chicken Caesar Salad';   img='caesar-salad.jpg';         tag='Lunch';      time='27 min'; diff='Easy'   }
  'tomato-basil-soup-grilled-cheese.html' = @{ title='Tomato Basil Soup & Grilled Cheese'; img='tomato-soup.jpg';  tag='Lunch';      time='40 min'; diff='Easy'   }
  'lemon-herb-baked-salmon.html'        = @{ title='Lemon Herb Baked Salmon';        img='baked-salmon.jpg';         tag='Dinner';     time='25 min'; diff='Easy'   }
  'one-pot-chicken-stir-fry.html'       = @{ title='One-Pot Chicken Stir Fry';       img='chicken-stirfry.jpg';      tag='Dinner';     time='30 min'; diff='Easy'   }
  'classic-chocolate-chip-cookies.html' = @{ title='Classic Chocolate Chip Cookies'; img='chocolate-cookies.jpg';    tag='Desserts';   time='35 min'; diff='Easy'   }
  'no-bake-strawberry-cheesecake.html'  = @{ title='No-Bake Strawberry Cheesecake';  img='no-bake-cheesecake.jpg';   tag='Desserts';   time='30 min + chill'; diff='Easy' }
  'garlic-parmesan-chicken-wings.html'  = @{ title='Garlic Parmesan Chicken Wings';  img='garlic-parmesan-wings.jpg';tag='Appetizers'; time='50 min'; diff='Medium' }
  'caprese-skewers.html'                = @{ title='Caprese Skewers';                img='caprese-skewers.jpg';      tag='Appetizers'; time='15 min'; diff='Easy'   }
  'fresh-strawberry-lemonade.html'      = @{ title='Fresh Strawberry Lemonade';      img='strawberry-lemonade.jpg';  tag='Drinks';     time='15 min'; diff='Easy'   }
  'mango-iced-green-tea.html'           = @{ title='Mango Iced Green Tea';           img='mango-iced-tea.jpg';       tag='Drinks';     time='20 min'; diff='Easy'   }
  'banana-oat-pancakes.html'            = @{ title='Banana Oat Pancakes';            img='banana-oat-pancakes.jpg';  tag='Breakfast';  time='25 min'; diff='Easy'   }
  'berry-yogurt-parfait.html'           = @{ title='Greek Yogurt Berry Parfait';     img='berry-yogurt-parfait.jpg'; tag='Breakfast';  time='10 min'; diff='Easy'   }
  'quinoa-veggie-bowl.html'             = @{ title='Quinoa Veggie Bowl';             img='quinoa-veggie-bowl.jpg';   tag='Lunch';      time='30 min'; diff='Easy'   }
  'turkey-avocado-wrap.html'            = @{ title='Turkey Avocado Wrap';            img='turkey-avocado-wrap.jpg';  tag='Lunch';      time='15 min'; diff='Easy'   }
  'creamy-tuscan-chicken.html'          = @{ title='Creamy Tuscan Chicken';          img='creamy-tuscan-chicken.jpg';tag='Dinner';     time='35 min'; diff='Medium' }
  'vegetable-fried-rice.html'           = @{ title='Vegetable Fried Rice';           img='vegetable-fried-rice.jpg'; tag='Dinner';     time='25 min'; diff='Easy'   }
  'classic-banana-bread.html'           = @{ title='Classic Banana Bread';           img='banana-bread.jpg';         tag='Desserts';   time='1 hr 10 min'; diff='Easy' }
  'lemon-bars.html'                     = @{ title='Lemon Bars';                     img='lemon-bars.jpg';           tag='Desserts';   time='1 hr'; diff='Medium' }
  'spinach-artichoke-dip.html'          = @{ title='Spinach Artichoke Dip';          img='spinach-artichoke-dip.jpg';tag='Appetizers'; time='30 min'; diff='Easy'   }
  'loaded-nachos.html'                  = @{ title='Loaded Nachos';                  img='loaded-nachos.jpg';        tag='Appetizers'; time='20 min'; diff='Easy'   }
  'watermelon-mint-cooler.html'         = @{ title='Watermelon Mint Cooler';         img='watermelon-cooler.jpg';    tag='Drinks';     time='10 min'; diff='Easy'   }
  'iced-matcha-latte.html'              = @{ title='Iced Matcha Latte';              img='iced-matcha-latte.jpg';    tag='Drinks';     time='10 min'; diff='Easy'   }
}

$alts = @{
  'pancakes.jpg'           = 'Tall stack of fluffy buttermilk pancakes drizzled with maple syrup'
  'breakfast-burritos.jpg' = 'Veggie breakfast burritos wrapped in golden tortillas'
  'caesar-salad.jpg'       = 'Grilled chicken caesar salad with parmesan shavings and croutons'
  'tomato-soup.jpg'        = 'Creamy tomato basil soup served with golden grilled cheese sandwiches'
  'baked-salmon.jpg'       = 'Lemon herb baked salmon fillet on a serving plate'
  'chicken-stirfry.jpg'    = 'One-pot chicken stir fry with vegetables over steamed rice'
  'chocolate-cookies.jpg'  = 'Golden chocolate chip cookies stacked on a cooling rack'
  'no-bake-cheesecake.jpg' = 'No-bake strawberry cheesecake slice with glossy strawberry topping'
  'garlic-parmesan-wings.jpg' = 'Golden baked chicken wings tossed in garlic parmesan sauce'
  'caprese-skewers.jpg'    = 'Caprese skewers with cherry tomatoes, mozzarella and basil leaves'
  'strawberry-lemonade.jpg' = 'Pitcher of fresh strawberry lemonade with ice and mint'
  'mango-iced-tea.jpg'     = 'Tall glass of iced mango green tea with fresh mango pieces'
  'banana-oat-pancakes.jpg' = 'Fluffy banana oat pancakes stacked with banana slices and syrup'
  'berry-yogurt-parfait.jpg' = 'Greek yogurt parfait layered with berries and crunchy granola'
  'quinoa-veggie-bowl.jpg' = 'Colorful quinoa bowl with roasted vegetables and creamy dressing'
  'turkey-avocado-wrap.jpg' = 'Fresh turkey avocado wrap sliced in half showing the colorful filling'
  'creamy-tuscan-chicken.jpg' = 'Creamy Tuscan chicken with spinach and sun-dried tomatoes in a rich sauce'
  'vegetable-fried-rice.jpg' = 'Vegetable fried rice with peas, carrots and green onions in a wok'
  'banana-bread.jpg'       = 'Moist banana bread loaf with a slice cut out on a cooling rack'
  'lemon-bars.jpg'         = 'Lemon bars dusted with powdered sugar in a baking dish'
  'spinach-artichoke-dip.jpg' = 'Creamy spinach artichoke dip served warm with sliced bread'
  'loaded-nachos.jpg'      = 'Loaded nachos with melted cheese, beans and fresh toppings'
  'watermelon-cooler.jpg'  = 'Glass of watermelon mint cooler with fresh mint and lime'
  'iced-matcha-latte.jpg'  = 'Iced matcha latte with creamy milk and vibrant green matcha'
}

$cardDescs = @{
  'fluffy-buttermilk-pancakes.html' = 'Soft, cloud-like pancakes with golden edges. The perfect weekend breakfast.'
  'veggie-breakfast-burritos.html'  = 'Scrambled eggs, peppers and cheese wrapped in warm tortillas.'
  'grilled-chicken-caesar-salad.html' = 'Crisp romaine, grilled chicken and parmesan in a creamy classic dressing.'
  'tomato-basil-soup-grilled-cheese.html' = 'Comforting tomato basil soup with melty grilled cheese for dipping.'
  'lemon-herb-baked-salmon.html'    = 'Juicy salmon fillets baked with lemon, garlic and fresh herbs.'
  'one-pot-chicken-stir-fry.html'   = 'A speedy, flavorful chicken and vegetable stir fry made in a single pan.'
  'classic-chocolate-chip-cookies.html' = 'Crisp edges, soft centers and melty chocolate in every bite.'
  'no-bake-strawberry-cheesecake.html' = 'Creamy cheesecake with a buttery crust and bright strawberry topping.'
  'garlic-parmesan-chicken-wings.html' = 'Oven-baked wings tossed in buttery garlic and a shower of parmesan.'
  'caprese-skewers.html'            = 'Cherry tomatoes, mozzarella balls and basil on a stick with balsamic drizzle.'
  'fresh-strawberry-lemonade.html'  = 'Sweet strawberries and tart lemons in a pitcher-perfect summer drink.'
  'mango-iced-green-tea.html'       = 'Fragrant green tea sweetened with ripe mango, served over ice.'
  'banana-oat-pancakes.html'        = 'Blender pancakes with ripe bananas and oats — naturally sweet and fluffy.'
  'berry-yogurt-parfait.html'       = 'Creamy Greek yogurt, juicy berries and crunchy granola in a glass.'
  'quinoa-veggie-bowl.html'         = 'Fluffy quinoa, roasted veggies and a creamy lemon tahini dressing.'
  'turkey-avocado-wrap.html'        = 'Juicy turkey, creamy avocado and crisp veggies in a fresh wrap.'
  'creamy-tuscan-chicken.html'      = 'Golden chicken in a creamy garlic sauce with spinach and sun-dried tomatoes.'
  'vegetable-fried-rice.html'       = 'Better-than-takeout fried rice with crisp veggies, made in one pan.'
  'classic-banana-bread.html'       = 'Moist, tender and full of ripe banana flavor. The classic.'
  'lemon-bars.html'                 = 'Tangy lemon curd over a buttery shortbread crust.'
  'spinach-artichoke-dip.html'      = 'Creamy, cheesy baked dip — the party classic.'
  'loaded-nachos.html'              = 'Chips buried under melted cheese, beans and fresh toppings.'
  'watermelon-mint-cooler.html'     = 'Four-ingredient watermelon drink with lime and fresh mint.'
  'iced-matcha-latte.html'          = 'Creamy homemade matcha latte, cafe-style and ready in 10 minutes.'
}

$categories = @(
  @{ file='breakfast';  title='Breakfast Recipes';   desc='Start your day right with easy, comforting breakfasts — from fluffy pancakes to hearty breakfast burritos.'; recipes=@('fluffy-buttermilk-pancakes.html','veggie-breakfast-burritos.html','banana-oat-pancakes.html','berry-yogurt-parfait.html') }
  @{ file='lunch';      title='Lunch Recipes';       desc='Light, quick and satisfying lunches that fit into busy days — salads, soups and more.'; recipes=@('grilled-chicken-caesar-salad.html','tomato-basil-soup-grilled-cheese.html','quinoa-veggie-bowl.html','turkey-avocado-wrap.html') }
  @{ file='dinner';     title='Dinner Recipes';      desc='Easy weeknight dinners the whole family will love, most ready in 30 minutes or less.'; recipes=@('lemon-herb-baked-salmon.html','one-pot-chicken-stir-fry.html','creamy-tuscan-chicken.html','vegetable-fried-rice.html') }
  @{ file='desserts';   title='Dessert Recipes';     desc='Sweet endings for every occasion — classic cookies, creamy cheesecakes and no-bake favorites.'; recipes=@('classic-chocolate-chip-cookies.html','no-bake-strawberry-cheesecake.html','classic-banana-bread.html','lemon-bars.html') }
  @{ file='appetizers'; title='Appetizer Recipes';   desc='Easy starters and party bites — crispy wings, fresh skewers and everything in between.'; recipes=@('garlic-parmesan-chicken-wings.html','caprese-skewers.html','spinach-artichoke-dip.html','loaded-nachos.html') }
  @{ file='drinks';     title='Drink Recipes';       desc='Refreshing homemade drinks — from fruity lemonades to fragrant iced teas.'; recipes=@('fresh-strawberry-lemonade.html','mango-iced-green-tea.html','watermelon-mint-cooler.html','iced-matcha-latte.html') }
)

function New-CardHtml($file) {
  $c = $cards[$file]
  $alt = $alts[$c.img]
  $desc = $cardDescs[$file]
  return @"
          <article class="recipe-card">
            <a class="thumb" href="../recipes/$file">
              <img src="../assets/images/$($c.img)" alt="$alt" width="450" height="600">
              <span class="thumb-tag">$($c.tag)</span>
            </a>
            <div class="recipe-card-body">
              <h3><a href="../recipes/$file">$($c.title)</a></h3>
              <p>$desc</p>
              <div class="recipe-meta">
                <span><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>$($c.time)</span>
                <span>$($c.diff)</span>
              </div>
              <a class="btn btn-ghost card-btn" href="../recipes/$file">View Recipe</a>
            </div>
          </article>
"@
}

$header = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>%%PAGE_TITLE%% | Simply Tasty</title>
  <meta name="description" content="%%META_DESC%%">
  <link rel="canonical" href="%%CANONICAL%%">
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="Simply Tasty">
  <meta property="og:title" content="%%PAGE_TITLE%% | Simply Tasty">
  <meta property="og:description" content="%%META_DESC%%">
  <meta property="og:url" content="%%CANONICAL%%">
  <meta property="og:image" content="%%OG_IMAGE%%">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="%%PAGE_TITLE%% | Simply Tasty">
  <meta name="twitter:description" content="%%META_DESC%%">
  <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Ccircle cx='32' cy='32' r='32' fill='%23c85d36'/%3E%3Ctext x='32' y='42' font-size='30' text-anchor='middle'%3E%E2%9C%96%3C/text%3E%3C/svg%3E">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700;800&family=Nunito+Sans:ital,opsz,wght@0,6..12,400;0,6..12,700;0,6..12,800;1,6..12,400&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>

  <header class="site-header">
    <div class="container header-inner">
      <a class="logo" href="../index.html" aria-label="Simply Tasty home">
        <span class="logo-mark" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M4 3v7a2 2 0 0 0 2 2h0a2 2 0 0 0 2-2V3"/><path d="M8 3v7a2 2 0 0 1-4 0V3"/><path d="M12 3v18"/><path d="M17 3a5 5 0 0 0 0 9h2v9"/>
          </svg>
        </span>
        Simply Tasty
      </a>
      <nav class="main-nav" aria-label="Main navigation">
        <ul>
          <li><a href="../index.html">Home</a></li>
          <li><a href="../recipes.html" aria-current="page">Recipes</a></li>
          <li><a href="../recipes.html#categories">Categories</a></li>
          <li><a href="../about.html">About</a></li>
          <li><a href="../contact.html">Contact</a></li>
        </ul>
      </nav>
      <button class="nav-toggle" aria-label="Toggle menu" aria-expanded="false">
        <span></span><span></span><span></span>
      </button>
    </div>
  </header>

  <main>

    <section class="category-hero">
      <div class="container">
        <span class="eyebrow">Category</span>
        <h1>%%PAGE_TITLE%%</h1>
        <p>%%CAT_DESC%%</p>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="recipe-grid">
%%RECIPE_CARDS%%
        </div>
        <div style="text-align:center; margin-top: 48px;">
          <a class="btn btn-primary" href="../recipes.html">Browse All Recipes</a>
        </div>
      </div>
    </section>

  </main>
'@

$footer = @'
  <footer class="site-footer">
    <div class="container">
      <div class="footer-inner">
        <div class="footer-brand">
          <a class="logo" href="../index.html">
            <span class="logo-mark" aria-hidden="true">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M4 3v7a2 2 0 0 0 2 2h0a2 2 0 0 0 2-2V3"/><path d="M8 3v7a2 2 0 0 1-4 0V3"/><path d="M12 3v18"/><path d="M17 3a5 5 0 0 0 0 9h2v9"/>
              </svg>
            </span>
            Simply Tasty
          </a>
          <p>Delicious Recipes, Made Simple. Easy, tasty recipes for every day.</p>
        </div>
        <div class="footer-col">
          <h4>Explore</h4>
          <ul>
            <li><a href="../recipes.html">Recipes</a></li>
            <li><a href="../recipes.html#categories">Categories</a></li>
            <li><a href="../about.html">About</a></li>
            <li><a href="../contact.html">Contact</a></li>
          </ul>
        </div>
        <div class="footer-col">
          <h4>Categories</h4>
          <ul>
            <li><a href="breakfast.html">Breakfast</a></li>
            <li><a href="lunch.html">Lunch</a></li>
            <li><a href="dinner.html">Dinner</a></li>
            <li><a href="desserts.html">Desserts</a></li>
            <li><a href="appetizers.html">Appetizers</a></li>
            <li><a href="drinks.html">Drinks</a></li>
          </ul>
        </div>
        <div class="footer-col">
          <h4>Legal &amp; Social</h4>
          <ul>
            <li><a href="../privacy.html">Privacy Policy</a></li>
            <li><a href="../terms.html">Terms of Use</a></li>
          </ul>
          <div class="social-links" style="margin-top: 16px;">
            <a href="#" aria-label="Follow Simply Tasty on Pinterest">
              <svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2C6.48 2 2 6.48 2 12c0 4.24 2.64 7.86 6.36 9.31-.09-.79-.17-2.01.03-2.87.18-.78 1.18-5.02 1.18-5.02s-.3-.6-.3-1.49c0-1.39.81-2.43 1.81-2.43.86 0 1.27.64 1.27 1.41 0 .86-.55 2.15-.83 3.34-.24 1 .5 1.81 1.48 1.81 1.78 0 3.14-1.87 3.14-4.58 0-2.39-1.72-4.07-4.18-4.07-2.85 0-4.52 2.14-4.52 4.35 0 .86.33 1.78.74 2.29.08.1.09.19.07.29-.08.31-.25 1-.28 1.14-.04.19-.15.23-.34.14-1.25-.58-2.03-2.41-2.03-3.88 0-3.16 2.29-6.06 6.62-6.06 3.47 0 6.17 2.47 6.17 5.78 0 3.45-2.18 6.23-5.2 6.23-1.02 0-1.97-.53-2.3-1.15l-.62 2.38c-.23.87-.84 1.96-1.25 2.63.94.29 1.94.45 2.98.45 5.52 0 10-4.48 10-10S17.52 2 12 2z"/></svg>
            </a>
            <a href="#" aria-label="Follow Simply Tasty on Instagram">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="2" width="20" height="20" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.5" cy="6.5" r="1" fill="currentColor" stroke="none"/></svg>
            </a>
          </div>
        </div>
      </div>
      <div class="footer-bottom">
        <span>&copy; 2026 Simply Tasty. All rights reserved.</span>
        <span>Made with love in the kitchen</span>
      </div>
    </div>
  </footer>

  <script src="../assets/js/main.js"></script>
</body>
</html>
'@

$catImg = @{
  breakfast  = 'cat-breakfast.jpg'
  lunch      = 'cat-lunch.jpg'
  dinner     = 'cat-dinner.jpg'
  desserts   = 'cat-desserts.jpg'
  appetizers = 'cat-appetizers.jpg'
  drinks     = 'cat-drinks.jpg'
}

foreach ($cat in $categories) {
  $canonical = "$site/categories/$($cat.file).html"
  $cardsHtml = ''
  foreach ($rf in $cat.recipes) { $cardsHtml += New-CardHtml $rf }
  $img = $catImg[$cat.file]
  $meta = "Explore easy $($cat.file) recipes at Simply Tasty. $($cat.desc)"

  $page = $header
  $page = $page.Replace('%%PAGE_TITLE%%', $cat.title)
  $page = $page.Replace('%%CAT_DESC%%', $cat.desc)
  $page = $page.Replace('%%META_DESC%%', $meta)
  $page = $page.Replace('%%CANONICAL%%', $canonical)
  $page = $page.Replace('%%OG_IMAGE%%', "$site/assets/images/$img")
  $page = $page.Replace('%%RECIPE_CARDS%%', $cardsHtml.TrimEnd("`n"))
  $page += $footer

  $out = Join-Path $outDir ($cat.file + '.html')
  [System.IO.File]::WriteAllText($out, $page, (New-Object System.Text.UTF8Encoding($true)))
  Write-Output "Generated $out"
}

# ============ recipes.html (all recipes listing) ============
function New-RootCardHtml($file) {
  $c = $cards[$file]
  $alt = $alts[$c.img]
  $desc = $cardDescs[$file]
  return @"
          <article class="recipe-card" data-category="$($c.tag)">
            <a class="thumb" href="recipes/$file">
              <img src="assets/images/$($c.img)" alt="$alt" width="450" height="600">
              <span class="thumb-tag">$($c.tag)</span>
            </a>
            <div class="recipe-card-body">
              <h3><a href="recipes/$file">$($c.title)</a></h3>
              <p>$desc</p>
              <div class="recipe-meta">
                <span><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>$($c.time)</span>
                <span>$($c.diff)</span>
              </div>
              <a class="btn btn-ghost card-btn" href="recipes/$file">View Recipe</a>
            </div>
          </article>
"@
}

$listingHeader = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>All Recipes | Simply Tasty</title>
  <meta name="description" content="Browse all Simply Tasty recipes — easy breakfasts, lunches, dinners, desserts, appetizers and drinks. Simple recipes made for real life.">
  <link rel="canonical" href="https://www.simplytasty.example/recipes.html">
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="Simply Tasty">
  <meta property="og:title" content="All Recipes | Simply Tasty">
  <meta property="og:description" content="Browse all Simply Tasty recipes — easy breakfasts, lunches, dinners, desserts, appetizers and drinks.">
  <meta property="og:url" content="https://www.simplytasty.example/recipes.html">
  <meta property="og:image" content="https://www.simplytasty.example/assets/images/hero.jpg">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="All Recipes | Simply Tasty">
  <meta name="twitter:description" content="Easy, delicious recipes for every occasion.">
  <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Ccircle cx='32' cy='32' r='32' fill='%23c85d36'/%3E%3Ctext x='32' y='42' font-size='30' text-anchor='middle'%3E%E2%9C%96%3C/text%3E%3C/svg%3E">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700;800&family=Nunito+Sans:ital,opsz,wght@0,6..12,400;0,6..12,700;0,6..12,800;1,6..12,400&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>

  <header class="site-header">
    <div class="container header-inner">
      <a class="logo" href="index.html" aria-label="Simply Tasty home">
        <span class="logo-mark" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M4 3v7a2 2 0 0 0 2 2h0a2 2 0 0 0 2-2V3"/><path d="M8 3v7a2 2 0 0 1-4 0V3"/><path d="M12 3v18"/><path d="M17 3a5 5 0 0 0 0 9h2v9"/>
          </svg>
        </span>
        Simply Tasty
      </a>
      <nav class="main-nav" aria-label="Main navigation">
        <ul>
          <li><a href="index.html">Home</a></li>
          <li><a href="recipes.html" aria-current="page">Recipes</a></li>
          <li><a href="recipes.html#categories">Categories</a></li>
          <li><a href="about.html">About</a></li>
          <li><a href="contact.html">Contact</a></li>
        </ul>
      </nav>
      <button class="nav-toggle" aria-label="Toggle menu" aria-expanded="false">
        <span></span><span></span><span></span>
      </button>
    </div>
  </header>

  <main>

    <section class="category-hero">
      <div class="container">
        <span class="eyebrow">The full collection</span>
        <h1>All Recipes</h1>
        <p>Every Simply Tasty recipe in one place. Filter by category to find exactly what you are craving.</p>
      </div>
    </section>

    <section class="section" id="categories">
      <div class="container">
        <div class="filters" role="group" aria-label="Filter recipes by category">
          <button class="filter-btn active" data-filter="all">All</button>
          <button class="filter-btn" data-filter="Breakfast">Breakfast</button>
          <button class="filter-btn" data-filter="Lunch">Lunch</button>
          <button class="filter-btn" data-filter="Dinner">Dinner</button>
          <button class="filter-btn" data-filter="Desserts">Desserts</button>
          <button class="filter-btn" data-filter="Appetizers">Appetizers</button>
          <button class="filter-btn" data-filter="Drinks">Drinks</button>
        </div>

        <div class="recipe-grid">
%%RECIPE_CARDS%%
        </div>
      </div>
    </section>

    <section class="section" style="padding-top: 0;">
      <div class="container">
        <div class="newsletter">
          <span class="eyebrow" style="color: rgba(255,255,255,0.85);">Never miss a recipe</span>
          <h2>Get Delicious Recipes in Your Inbox</h2>
          <p>Subscribe for new recipes, cooking inspiration, and tasty ideas.</p>
          <form class="newsletter-form" action="#" method="post" novalidate>
            <label for="newsletter-email" style="position:absolute;width:1px;height:1px;overflow:hidden;clip:rect(0 0 0 0);">Email address</label>
            <input type="email" id="newsletter-email" name="email" placeholder="Your email address" required>
            <button type="submit" class="btn btn-primary">Subscribe</button>
          </form>
          <p class="form-success" role="status"></p>
          <p class="form-note">No spam, ever. Unsubscribe anytime.</p>
        </div>
      </div>
    </section>

  </main>
'@

$listingFooter = @'
  <footer class="site-footer">
    <div class="container">
      <div class="footer-inner">
        <div class="footer-brand">
          <a class="logo" href="index.html">
            <span class="logo-mark" aria-hidden="true">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M4 3v7a2 2 0 0 0 2 2h0a2 2 0 0 0 2-2V3"/><path d="M8 3v7a2 2 0 0 1-4 0V3"/><path d="M12 3v18"/><path d="M17 3a5 5 0 0 0 0 9h2v9"/>
              </svg>
            </span>
            Simply Tasty
          </a>
          <p>Delicious Recipes, Made Simple. Easy, tasty recipes for every day.</p>
        </div>
        <div class="footer-col">
          <h4>Explore</h4>
          <ul>
            <li><a href="recipes.html">Recipes</a></li>
            <li><a href="recipes.html#categories">Categories</a></li>
            <li><a href="about.html">About</a></li>
            <li><a href="contact.html">Contact</a></li>
          </ul>
        </div>
        <div class="footer-col">
          <h4>Categories</h4>
          <ul>
            <li><a href="categories/breakfast.html">Breakfast</a></li>
            <li><a href="categories/lunch.html">Lunch</a></li>
            <li><a href="categories/dinner.html">Dinner</a></li>
            <li><a href="categories/desserts.html">Desserts</a></li>
            <li><a href="categories/appetizers.html">Appetizers</a></li>
            <li><a href="categories/drinks.html">Drinks</a></li>
          </ul>
        </div>
        <div class="footer-col">
          <h4>Legal &amp; Social</h4>
          <ul>
            <li><a href="privacy.html">Privacy Policy</a></li>
            <li><a href="terms.html">Terms of Use</a></li>
          </ul>
          <div class="social-links" style="margin-top: 16px;">
            <a href="#" aria-label="Follow Simply Tasty on Pinterest">
              <svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2C6.48 2 2 6.48 2 12c0 4.24 2.64 7.86 6.36 9.31-.09-.79-.17-2.01.03-2.87.18-.78 1.18-5.02 1.18-5.02s-.3-.6-.3-1.49c0-1.39.81-2.43 1.81-2.43.86 0 1.27.64 1.27 1.41 0 .86-.55 2.15-.83 3.34-.24 1 .5 1.81 1.48 1.81 1.78 0 3.14-1.87 3.14-4.58 0-2.39-1.72-4.07-4.18-4.07-2.85 0-4.52 2.14-4.52 4.35 0 .86.33 1.78.74 2.29.08.1.09.19.07.29-.08.31-.25 1-.28 1.14-.04.19-.15.23-.34.14-1.25-.58-2.03-2.41-2.03-3.88 0-3.16 2.29-6.06 6.62-6.06 3.47 0 6.17 2.47 6.17 5.78 0 3.45-2.18 6.23-5.2 6.23-1.02 0-1.97-.53-2.3-1.15l-.62 2.38c-.23.87-.84 1.96-1.25 2.63.94.29 1.94.45 2.98.45 5.52 0 10-4.48 10-10S17.52 2 12 2z"/></svg>
            </a>
            <a href="#" aria-label="Follow Simply Tasty on Instagram">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="2" width="20" height="20" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.5" cy="6.5" r="1" fill="currentColor" stroke="none"/></svg>
            </a>
          </div>
        </div>
      </div>
      <div class="footer-bottom">
        <span>&copy; 2026 Simply Tasty. All rights reserved.</span>
        <span>Made with love in the kitchen</span>
      </div>
    </div>
  </footer>

  <script src="assets/js/main.js"></script>
</body>
</html>
'@

$allRecipeFiles = @(
  'fluffy-buttermilk-pancakes.html','veggie-breakfast-burritos.html','banana-oat-pancakes.html','berry-yogurt-parfait.html',
  'grilled-chicken-caesar-salad.html','tomato-basil-soup-grilled-cheese.html','quinoa-veggie-bowl.html','turkey-avocado-wrap.html',
  'lemon-herb-baked-salmon.html','one-pot-chicken-stir-fry.html','creamy-tuscan-chicken.html','vegetable-fried-rice.html',
  'classic-chocolate-chip-cookies.html','no-bake-strawberry-cheesecake.html','classic-banana-bread.html','lemon-bars.html',
  'garlic-parmesan-chicken-wings.html','caprese-skewers.html','spinach-artichoke-dip.html','loaded-nachos.html',
  'fresh-strawberry-lemonade.html','mango-iced-green-tea.html','watermelon-mint-cooler.html','iced-matcha-latte.html'
)

$allCards = ''
foreach ($rf in $allRecipeFiles) { $allCards += New-RootCardHtml $rf }

$listing = $listingHeader
$listing = $listing.Replace('%%RECIPE_CARDS%%', $allCards.TrimEnd("`n"))
$listing += $listingFooter

$listingOut = Join-Path (Join-Path $PSScriptRoot '..') 'recipes.html'
[System.IO.File]::WriteAllText($listingOut, $listing, (New-Object System.Text.UTF8Encoding($true)))
Write-Output "Generated $listingOut"
