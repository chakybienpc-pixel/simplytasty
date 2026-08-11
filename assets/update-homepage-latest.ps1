# Replaces the "Latest Recipes" section on the homepage with the 6 newest recipes.
$ErrorActionPreference = 'Stop'
$p = "C:\Users\Qiubralys\Documents\1234\index.html"
$c = [System.IO.File]::ReadAllText($p, [System.Text.Encoding]::UTF8)

$startMarker = '    <!-- Latest Recipes -->'
$endMarker = '    <!-- About -->'
$s = $c.IndexOf($startMarker)
$e = $c.IndexOf($endMarker)
if ($s -lt 0 -or $e -lt 0) { throw 'Markers not found' }

$newSection = @'
    <!-- Latest Recipes -->
    <section class="section" style="padding-top: 0;">
      <div class="container">
        <div class="section-head">
          <span class="eyebrow">Fresh from the kitchen</span>
          <h2>Latest Recipes</h2>
          <p>New ideas to keep your meals exciting all week long.</p>
        </div>
        <div class="recipe-grid">
          <article class="recipe-card">
            <a class="thumb" href="recipes/banana-oat-pancakes.html">
              <img src="assets/images/banana-oat-pancakes.jpg" alt="Fluffy banana oat pancakes stacked with banana slices and syrup" width="450" height="600">
              <span class="thumb-tag">Breakfast</span>
            </a>
            <div class="recipe-card-body">
              <h3><a href="recipes/banana-oat-pancakes.html">Banana Oat Pancakes</a></h3>
              <p>Blender pancakes with ripe bananas and oats — naturally sweet and fluffy.</p>
              <div class="recipe-meta">
                <span><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>25 min</span>
                <span>Easy</span>
              </div>
              <a class="btn btn-ghost card-btn" href="recipes/banana-oat-pancakes.html">View Recipe</a>
            </div>
          </article>

          <article class="recipe-card">
            <a class="thumb" href="recipes/quinoa-veggie-bowl.html">
              <img src="assets/images/quinoa-veggie-bowl.jpg" alt="Colorful quinoa bowl with roasted vegetables and creamy dressing" width="450" height="600">
              <span class="thumb-tag">Lunch</span>
            </a>
            <div class="recipe-card-body">
              <h3><a href="recipes/quinoa-veggie-bowl.html">Quinoa Veggie Bowl</a></h3>
              <p>Fluffy quinoa, roasted veggies and a creamy lemon tahini dressing.</p>
              <div class="recipe-meta">
                <span><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>30 min</span>
                <span>Easy</span>
              </div>
              <a class="btn btn-ghost card-btn" href="recipes/quinoa-veggie-bowl.html">View Recipe</a>
            </div>
          </article>

          <article class="recipe-card">
            <a class="thumb" href="recipes/creamy-tuscan-chicken.html">
              <img src="assets/images/creamy-tuscan-chicken.jpg" alt="Creamy Tuscan chicken with spinach and sun-dried tomatoes in a rich sauce" width="450" height="600">
              <span class="thumb-tag">Dinner</span>
            </a>
            <div class="recipe-card-body">
              <h3><a href="recipes/creamy-tuscan-chicken.html">Creamy Tuscan Chicken</a></h3>
              <p>Golden chicken in a creamy garlic sauce with spinach and sun-dried tomatoes.</p>
              <div class="recipe-meta">
                <span><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>35 min</span>
                <span>Medium</span>
              </div>
              <a class="btn btn-ghost card-btn" href="recipes/creamy-tuscan-chicken.html">View Recipe</a>
            </div>
          </article>

          <article class="recipe-card">
            <a class="thumb" href="recipes/lemon-bars.html">
              <img src="assets/images/lemon-bars.jpg" alt="Lemon bars dusted with powdered sugar in a baking dish" width="450" height="600">
              <span class="thumb-tag">Desserts</span>
            </a>
            <div class="recipe-card-body">
              <h3><a href="recipes/lemon-bars.html">Lemon Bars</a></h3>
              <p>Tangy lemon curd over a buttery shortbread crust.</p>
              <div class="recipe-meta">
                <span><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>1 hr</span>
                <span>Medium</span>
              </div>
              <a class="btn btn-ghost card-btn" href="recipes/lemon-bars.html">View Recipe</a>
            </div>
          </article>

          <article class="recipe-card">
            <a class="thumb" href="recipes/loaded-nachos.html">
              <img src="assets/images/loaded-nachos.jpg" alt="Loaded nachos with melted cheese, beans and fresh toppings" width="450" height="600">
              <span class="thumb-tag">Appetizers</span>
            </a>
            <div class="recipe-card-body">
              <h3><a href="recipes/loaded-nachos.html">Loaded Nachos</a></h3>
              <p>Chips buried under melted cheese, beans and fresh toppings.</p>
              <div class="recipe-meta">
                <span><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>20 min</span>
                <span>Easy</span>
              </div>
              <a class="btn btn-ghost card-btn" href="recipes/loaded-nachos.html">View Recipe</a>
            </div>
          </article>

          <article class="recipe-card">
            <a class="thumb" href="recipes/iced-matcha-latte.html">
              <img src="assets/images/iced-matcha-latte.jpg" alt="Iced matcha latte with creamy milk and vibrant green matcha" width="450" height="600">
              <span class="thumb-tag">Drinks</span>
            </a>
            <div class="recipe-card-body">
              <h3><a href="recipes/iced-matcha-latte.html">Iced Matcha Latte</a></h3>
              <p>Creamy homemade matcha latte, cafe-style and ready in 10 minutes.</p>
              <div class="recipe-meta">
                <span><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>10 min</span>
                <span>Easy</span>
              </div>
              <a class="btn btn-ghost card-btn" href="recipes/iced-matcha-latte.html">View Recipe</a>
            </div>
          </article>
        </div>
      </div>
    </section>

'@

$c = $c.Substring(0, $s) + $newSection + $c.Substring($e)
[System.IO.File]::WriteAllText($p, $c, (New-Object System.Text.UTF8Encoding($true)))
Write-Output "Section Latest Recipes mise a jour"
