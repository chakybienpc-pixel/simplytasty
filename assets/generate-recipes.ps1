# Generates all recipe pages for Simply Tasty from a shared template.
# Run: powershell -ExecutionPolicy Bypass -File generate-recipes.ps1
$ErrorActionPreference = 'Stop'
$outDir = Join-Path $PSScriptRoot '..'
$site = 'https://www.simplytasty.example'

# --- Recipe card metadata (shared by cards, related, and pages) ---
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

# --- Recipe full data ---
$recipes = @(
  @{
    file = 'fluffy-buttermilk-pancakes.html'
    catFile = 'breakfast'
    metaDesc = 'Learn how to make the fluffiest buttermilk pancakes with this simple recipe. Golden edges, soft centers and maple syrup â€” ready in 25 minutes.'
    keywords = 'buttermilk pancakes, fluffy pancakes, easy breakfast'
    intro = 'Soft, cloud-like buttermilk pancakes with golden edges and a tender crumb. This simple recipe uses everyday ingredients and comes together in about 25 minutes â€” perfect for a lazy weekend breakfast.'
    prep = '10 minutes'; cook = '15 minutes'; total = '25 minutes'; servings = '4 servings'
    ingredients = @(
      '2 cups (250 g) all-purpose flour'
      '2 tablespoons granulated sugar'
      '2 teaspoons baking powder'
      '1/2 teaspoon baking soda'
      '1/2 teaspoon salt'
      '2 cups (480 ml) buttermilk'
      '2 large eggs'
      '3 tablespoons unsalted butter, melted'
      '1 teaspoon vanilla extract'
      'Butter and maple syrup, for serving'
    )
    instructions = @(
      'In a large bowl, whisk together the flour, sugar, baking powder, baking soda and salt.'
      'In a separate bowl, whisk the buttermilk, eggs, melted butter and vanilla extract until combined.'
      'Pour the wet ingredients into the dry ingredients and stir gently with a spatula until just combined. A few small lumps are fine â€” do not overmix.'
      'Let the batter rest for 5 minutes while you heat a large nonstick skillet over medium heat.'
      'Lightly butter the skillet. Pour 1/4 cup of batter per pancake. Cook until bubbles form on the surface and the edges look set, about 2 to 3 minutes, then flip and cook 1 to 2 minutes more until golden.'
      'Keep pancakes warm in a low oven while cooking the rest. Serve stacked with butter and maple syrup.'
    )
    notes = @(
      'No buttermilk? Add 2 tablespoons of lemon juice or white vinegar to 2 cups of milk, stir, and let it sit for 5 minutes.'
      'For extra-fluffy pancakes, separate the eggs and fold the beaten whites into the batter last.'
      'Leftover pancakes freeze well for up to 2 months â€” reheat in a toaster or skillet.'
    )
    related = @('veggie-breakfast-burritos.html','no-bake-strawberry-cheesecake.html','fresh-strawberry-lemonade.html')
  }
  @{
    file = 'veggie-breakfast-burritos.html'
    catFile = 'breakfast'
    metaDesc = 'Easy veggie breakfast burritos with scrambled eggs, peppers and cheese. A make-ahead favorite that is ready in 25 minutes.'
    keywords = 'breakfast burritos, veggie burritos, make ahead breakfast'
    intro = 'Packed with scrambled eggs, colorful peppers and melty cheese, these veggie breakfast burritos are a hearty way to start the day. They come together in about 25 minutes and freeze beautifully for busy mornings.'
    prep = '10 minutes'; cook = '15 minutes'; total = '25 minutes'; servings = '4 burritos'
    ingredients = @(
      '6 large eggs'
      '2 tablespoons milk'
      '1/2 teaspoon salt'
      '1/4 teaspoon black pepper'
      '1 tablespoon olive oil'
      '1 small red bell pepper, diced'
      '1 small green bell pepper, diced'
      '1/2 small red onion, diced'
      '1 cup shredded cheddar cheese'
      '4 large flour tortillas'
      '1/2 cup salsa, for serving (optional)'
    )
    instructions = @(
      'In a bowl, whisk the eggs with the milk, salt and pepper until well combined.'
      'Heat the olive oil in a large nonstick skillet over medium heat. Add the bell peppers and onion and cook, stirring, for 4 to 5 minutes until softened.'
      'Pour the eggs into the skillet and cook, stirring gently, until softly scrambled, about 2 to 3 minutes. Remove from the heat and stir in the cheddar.'
      'Warm the tortillas in a dry skillet or microwave for 20 seconds so they are pliable.'
      'Divide the egg filling between the tortillas. Fold in the sides and roll each burrito tightly.'
      'Optional: toast the burritos seam-side down in the skillet for 1 to 2 minutes until golden. Serve with salsa.'
    )
    notes = @(
      'Make ahead: wrap each burrito in foil and refrigerate for up to 3 days or freeze for up to 1 month. Reheat in the oven or microwave.'
      'Swap the cheddar for pepper jack, feta or your favorite cheese.'
      'Add black beans or roasted potatoes for a more filling burrito.'
    )
    related = @('fluffy-buttermilk-pancakes.html','one-pot-chicken-stir-fry.html','grilled-chicken-caesar-salad.html')
  }
  @{
    file = 'grilled-chicken-caesar-salad.html'
    catFile = 'lunch'
    metaDesc = 'A simple grilled chicken caesar salad with crisp romaine, parmesan and croutons. The perfect light lunch, ready in under 30 minutes.'
    keywords = 'caesar salad, grilled chicken salad, easy lunch'
    intro = 'This grilled chicken caesar salad brings crisp romaine, juicy chicken and nutty parmesan together with a creamy classic dressing. It is an easy, satisfying lunch you can have on the table in under 30 minutes.'
    prep = '15 minutes'; cook = '12 minutes'; total = '27 minutes'; servings = '2 large servings'
    ingredients = @(
      '2 boneless, skinless chicken breasts (about 6 oz each)'
      '1 tablespoon olive oil'
      '1/2 teaspoon salt'
      '1/2 teaspoon black pepper'
      '1/2 teaspoon garlic powder'
      '1 large head romaine lettuce, chopped'
      '1 cup cherry tomatoes, halved'
      '1/2 cup shaved parmesan cheese'
      '1 cup croutons'
      '1/2 cup caesar dressing'
    )
    instructions = @(
      'Season the chicken breasts on both sides with olive oil, salt, pepper and garlic powder.'
      'Heat a grill pan or outdoor grill over medium-high heat. Cook the chicken for 6 minutes per side, until the internal temperature reaches 165Â°F. Rest for 5 minutes, then slice.'
      'Meanwhile, arrange the chopped romaine in a large salad bowl and top with the cherry tomatoes.'
      'Add the sliced chicken, shaved parmesan and croutons to the bowl.'
      'Drizzle with the caesar dressing, toss gently and serve immediately.'
    )
    notes = @(
      'Short on time? Use a rotisserie chicken and shred or slice it instead of grilling.'
      'Make your own croutons by toasting cubed bread with olive oil, salt and garlic powder at 375Â°F for 10 minutes.'
      'Add the dressing just before serving to keep the croutons crisp.'
    )
    related = @('tomato-basil-soup-grilled-cheese.html','lemon-herb-baked-salmon.html','fresh-strawberry-lemonade.html')
  }
  @{
    file = 'tomato-basil-soup-grilled-cheese.html'
    catFile = 'lunch'
    metaDesc = 'Creamy tomato basil soup with buttery grilled cheese sandwiches. A comforting classic that is easy to make in 40 minutes.'
    keywords = 'tomato soup, grilled cheese, comfort food, easy lunch'
    intro = 'Silky tomato basil soup with a golden, buttery grilled cheese â€” a comforting duo that never gets old. This version comes together in one pot in about 40 minutes.'
    prep = '10 minutes'; cook = '30 minutes'; total = '40 minutes'; servings = '4 servings'
    ingredients = @(
      '2 tablespoons olive oil'
      '1 medium yellow onion, diced'
      '3 garlic cloves, minced'
      '2 cans (28 oz each) crushed tomatoes'
      '2 cups vegetable broth'
      '1 cup heavy cream'
      '1/2 cup fresh basil leaves, chopped'
      '1 teaspoon sugar'
      '1 teaspoon salt'
      '1/2 teaspoon black pepper'
      '8 slices sourdough bread'
      '4 tablespoons butter, softened'
      '8 slices cheddar cheese'
    )
    instructions = @(
      'Heat the olive oil in a large pot over medium heat. Add the onion and cook until soft, about 5 minutes. Add the garlic and cook 1 minute more.'
      'Stir in the crushed tomatoes, vegetable broth, sugar, salt and pepper. Bring to a simmer and cook for 20 minutes.'
      'Blend the soup until smooth using an immersion blender, or carefully transfer to a blender in batches.'
      'Stir in the heavy cream and basil. Taste and adjust seasoning. Keep warm over low heat.'
      'Meanwhile, butter one side of each bread slice. Build sandwiches with the cheddar, then cook in a skillet over medium heat for 2 to 3 minutes per side until golden and the cheese melts.'
      'Serve the soup with the grilled cheese sandwiches for dipping.'
    )
    notes = @(
      'Use coconut cream instead of heavy cream for a dairy-free version.'
      'The soup freezes well for up to 3 months â€” leave out the cream and stir it in when reheating.'
      'Add a pinch of red pepper flakes for gentle heat.'
    )
    related = @('grilled-chicken-caesar-salad.html','lemon-herb-baked-salmon.html','classic-chocolate-chip-cookies.html')
  }
  @{
    file = 'lemon-herb-baked-salmon.html'
    catFile = 'dinner'
    metaDesc = 'Juicy lemon herb baked salmon ready in 25 minutes. A healthy, easy weeknight dinner with simple pantry ingredients.'
    keywords = 'baked salmon, lemon herb salmon, easy dinner'
    intro = 'Flaky salmon fillets baked with lemon, garlic and fragrant herbs make an effortless yet impressive weeknight dinner. The whole dish is ready in about 25 minutes with just one baking dish to wash.'
    prep = '10 minutes'; cook = '15 minutes'; total = '25 minutes'; servings = '4 servings'
    ingredients = @(
      '4 salmon fillets (about 6 oz each)'
      '2 tablespoons olive oil'
      '2 tablespoons fresh lemon juice'
      '2 garlic cloves, minced'
      '1 teaspoon dried oregano'
      '1 teaspoon dried thyme'
      '1/2 teaspoon salt'
      '1/4 teaspoon black pepper'
      '1 lemon, sliced'
      'Fresh parsley, for garnish'
    )
    instructions = @(
      'Preheat the oven to 400Â°F. Lightly oil a baking dish.'
      'In a small bowl, whisk together the olive oil, lemon juice, garlic, oregano, thyme, salt and pepper.'
      'Place the salmon fillets in the baking dish and brush them all over with the lemon herb mixture.'
      'Lay the lemon slices over the fillets. Bake for 12 to 15 minutes, until the salmon flakes easily with a fork and reaches 145Â°F at the thickest part.'
      'Rest for 3 minutes, garnish with fresh parsley and serve with rice, roasted vegetables or a green salad.'
    )
    notes = @(
      'Check doneness at the 12-minute mark â€” ovens vary, and you want the center just cooked.'
      'Double the herbs if using fresh thyme and oregano.'
      'Try the same marinade on chicken thighs or shrimp â€” adjust the cooking time.'
    )
    related = @('one-pot-chicken-stir-fry.html','tomato-basil-soup-grilled-cheese.html','grilled-chicken-caesar-salad.html')
  }
  @{
    file = 'one-pot-chicken-stir-fry.html'
    catFile = 'dinner'
    metaDesc = 'One-pot chicken stir fry with crisp vegetables in a sweet and savory sauce. A quick weeknight dinner in 30 minutes.'
    keywords = 'chicken stir fry, one pot dinner, quick dinner'
    intro = 'Tender chicken, crisp vegetables and a glossy sweet-and-savory sauce, all cooked in a single pan. This one-pot stir fry is faster than takeout and perfect for busy evenings.'
    prep = '15 minutes'; cook = '15 minutes'; total = '30 minutes'; servings = '4 servings'
    ingredients = @(
      '1 lb (450 g) boneless chicken breast, sliced thin'
      '2 tablespoons soy sauce'
      '1 tablespoon cornstarch'
      '2 tablespoons vegetable oil'
      '1 red bell pepper, sliced'
      '1 yellow bell pepper, sliced'
      '1 cup broccoli florets'
      '1 carrot, julienned'
      '3 garlic cloves, minced'
      '1 tablespoon grated fresh ginger'
      '1/4 cup soy sauce'
      '2 tablespoons honey'
      '1 tablespoon rice vinegar'
      '1 teaspoon sesame oil'
      '1/4 cup water'
      'Cooked rice, for serving'
      'Sliced green onions, for garnish'
    )
    instructions = @(
      'In a bowl, toss the chicken with 2 tablespoons soy sauce and the cornstarch until coated.'
      'In a small bowl, mix the sauce: 1/4 cup soy sauce, honey, rice vinegar, sesame oil and water.'
      'Heat the vegetable oil in a large skillet or wok over high heat. Add the chicken in a single layer and sear without moving for 2 minutes, then stir-fry for 2 to 3 minutes more until golden and cooked through. Transfer to a plate.'
      'Add the peppers, broccoli and carrot to the skillet and stir-fry for 3 to 4 minutes until crisp-tender. Add the garlic and ginger and cook 30 seconds.'
      'Return the chicken to the skillet, pour in the sauce and stir until the sauce thickens and coats everything, about 1 to 2 minutes.'
      'Serve hot over steamed rice, garnished with green onions.'
    )
    notes = @(
      'Swap in any vegetables you have: snap peas, mushrooms, baby corn or bok choy all work.'
      'Add a pinch of chili flakes or a spoonful of sriracha for heat.'
      'Chicken thighs stay juicier than breasts â€” slice them thin and cook slightly longer.'
    )
    related = @('lemon-herb-baked-salmon.html','grilled-chicken-caesar-salad.html','tomato-basil-soup-grilled-cheese.html')
  }
  @{
    file = 'classic-chocolate-chip-cookies.html'
    catFile = 'desserts'
    metaDesc = 'The best classic chocolate chip cookies with crisp edges and soft, chewy centers. An easy dessert recipe ready in 35 minutes.'
    keywords = 'chocolate chip cookies, cookie recipe, easy dessert'
    intro = 'The timeless chocolate chip cookie with crisp golden edges, chewy centers and pools of melted chocolate. An easy recipe you will make again and again.'
    prep = '20 minutes'; cook = '15 minutes'; total = '35 minutes'; servings = '24 cookies'
    ingredients = @(
      '1 cup (2 sticks) unsalted butter, softened'
      '3/4 cup granulated sugar'
      '3/4 cup packed brown sugar'
      '2 large eggs'
      '2 teaspoons vanilla extract'
      '2 1/4 cups all-purpose flour'
      '1 teaspoon baking soda'
      '1 teaspoon salt'
      '2 cups semisweet chocolate chips'
    )
    instructions = @(
      'Preheat the oven to 350Â°F. Line two baking sheets with parchment paper.'
      'In a large bowl, cream the butter with both sugars until light and fluffy, about 2 to 3 minutes.'
      'Beat in the eggs one at a time, then the vanilla.'
      'Whisk the flour, baking soda and salt in a separate bowl, then stir into the butter mixture until just combined.'
      'Fold in the chocolate chips.'
      'Scoop heaping tablespoons of dough onto the baking sheets, spaced 2 inches apart. Bake for 10 to 12 minutes until the edges are golden but the centers still look soft.'
      'Cool on the baking sheet for 5 minutes, then transfer to a wire rack to finish cooling.'
    )
    notes = @(
      'For thicker cookies, chill the dough for 30 minutes before baking.'
      'Freeze scooped dough balls on a tray, then store in a bag â€” bake from frozen, adding 2 minutes.'
      'Pull the cookies out when the centers are slightly underdone for the chewiest result.'
    )
    related = @('no-bake-strawberry-cheesecake.html','fresh-strawberry-lemonade.html','fluffy-buttermilk-pancakes.html')
  }
  @{
    file = 'no-bake-strawberry-cheesecake.html'
    catFile = 'desserts'
    metaDesc = 'Creamy no-bake strawberry cheesecake with a buttery graham crust. No oven needed â€” just mix, chill and enjoy.'
    keywords = 'no bake cheesecake, strawberry cheesecake, easy dessert'
    intro = 'This no-bake strawberry cheesecake is luxuriously creamy with a buttery graham cracker crust. No oven required â€” just a little mixing and a few hours of chill time.'
    prep = '30 minutes'; cook = '0 minutes'; total = '4 hours 30 minutes'; servings = '8 servings'
    ingredients = @(
      '1 1/2 cups graham cracker crumbs'
      '1/4 cup granulated sugar'
      '6 tablespoons unsalted butter, melted'
      '16 oz (450 g) cream cheese, softened'
      '1/2 cup granulated sugar'
      '1 teaspoon vanilla extract'
      '1 cup heavy cream'
      '2 cups fresh strawberries, sliced'
      '3 tablespoons strawberry jam'
      '1 teaspoon water'
    )
    instructions = @(
      'Stir the graham cracker crumbs, 1/4 cup sugar and melted butter together. Press firmly into the bottom of a 9-inch springform pan. Chill for 15 minutes.'
      'In a large bowl, beat the cream cheese with the remaining 1/2 cup sugar and vanilla until completely smooth.'
      'In a separate bowl, whip the heavy cream to soft peaks. Fold it into the cream cheese mixture until smooth and airy.'
      'Spread the filling over the crust and smooth the top. Chill for at least 4 hours, ideally overnight.'
      'Shortly before serving, warm the jam with the water in a small saucepan until loose. Toss with the sliced strawberries and spoon over the cheesecake.'
    )
    notes = @(
      'Swap the strawberries for raspberries, mango or peaches â€” any soft fruit works.'
      'An overnight chill gives the cleanest slices.'
      'Dip a knife in hot water and wipe it between cuts for perfect slices.'
    )
    related = @('classic-chocolate-chip-cookies.html','caprese-skewers.html','fresh-strawberry-lemonade.html')
  }
  @{
    file = 'garlic-parmesan-chicken-wings.html'
    catFile = 'appetizers'
    metaDesc = 'Crispy oven-baked garlic parmesan chicken wings with a buttery garlic glaze. A crowd-pleasing appetizer in 50 minutes.'
    keywords = 'chicken wings, garlic parmesan wings, baked wings, party appetizer'
    intro = 'These oven-baked wings get a golden, crispy skin without a drop of frying oil, then get tossed in buttery garlic and parmesan. A game-day favorite that is easier than you think.'
    prep = '10 minutes'; cook = '40 minutes'; total = '50 minutes'; servings = '4 servings (about 16 wings)'
    difficulty = 'Medium'
    ingredients = @(
      '2 lb (900 g) chicken wings, split at the joint, tips removed'
      '1 tablespoon baking powder'
      '1 teaspoon salt'
      '1/2 teaspoon black pepper'
      '1 teaspoon garlic powder'
      '4 tablespoons unsalted butter'
      '4 garlic cloves, minced'
      '1/4 cup grated parmesan cheese'
      '2 tablespoons chopped fresh parsley'
      '1/2 teaspoon red pepper flakes'
    )
    instructions = @(
      'Preheat the oven to 425Â°F. Place a wire rack over a baking sheet lined with foil.'
      'Pat the wings thoroughly dry with paper towels. Toss with the baking powder, salt, pepper and garlic powder until evenly coated.'
      'Arrange the wings in a single layer on the rack. Bake for 40 minutes, flipping at the 20-minute mark, until deep golden and crisp.'
      'Melt the butter in a small skillet over medium heat. Add the garlic and cook, stirring, for 1 minute until fragrant.'
      'Toss the hot wings in the garlic butter, then sprinkle with the parmesan, parsley and red pepper flakes. Serve immediately.'
    )
    notes = @(
      'Baking powder (not soda) is the secret to crisp oven wings â€” it dries out the skin.'
      'For extra crunch, broil the wings for 2 minutes after baking, watching closely.'
      'Keep wings warm in a 200Â°F oven for up to 30 minutes before serving.'
    )
    related = @('caprese-skewers.html','one-pot-chicken-stir-fry.html','grilled-chicken-caesar-salad.html')
  }
  @{
    file = 'caprese-skewers.html'
    catFile = 'appetizers'
    metaDesc = 'Bright caprese skewers with cherry tomatoes, mozzarella and basil. The easiest 15-minute party appetizer.'
    keywords = 'caprese skewers, party appetizer, no cook recipe'
    intro = 'Skewered cherry tomatoes, creamy mozzarella and fresh basil dressed with olive oil and balsamic glaze. The quickest, prettiest appetizer you can make â€” done in 15 minutes.'
    prep = '15 minutes'; cook = '0 minutes'; total = '15 minutes'; servings = '12 skewers'
    ingredients = @(
      '12 cherry tomatoes'
      '12 small fresh mozzarella balls (bocconcini)'
      '24 fresh basil leaves'
      '12 short bamboo skewers'
      '2 tablespoons balsamic glaze'
      '2 tablespoons extra virgin olive oil'
      '1/4 teaspoon salt'
      '1/4 teaspoon black pepper'
    )
    instructions = @(
      'Pat the mozzarella balls dry with paper towels.'
      'Thread each skewer: tomato, a folded basil leaf, mozzarella, another basil leaf, tomato.'
      'Arrange the skewers on a serving platter.'
      'Drizzle with the olive oil and balsamic glaze, then sprinkle with salt and pepper.'
      'Serve immediately, or cover and chill for up to 2 hours before serving.'
    )
    notes = @(
      'Use a thick balsamic glaze or reduce 1/2 cup of balsamic vinegar over medium heat until syrupy.'
      'You can prep the skewers a few hours ahead â€” add the glaze and seasonings just before serving.'
      'Try pear tomatoes or halved heirlooms for variety.'
    )
    related = @('garlic-parmesan-chicken-wings.html','grilled-chicken-caesar-salad.html','no-bake-strawberry-cheesecake.html')
  }
  @{
    file = 'fresh-strawberry-lemonade.html'
    catFile = 'drinks'
    metaDesc = 'Refreshing fresh strawberry lemonade with real fruit. Sweet, tart and ready in 15 minutes â€” perfect for summer.'
    keywords = 'strawberry lemonade, homemade lemonade, summer drink'
    intro = 'Made with fresh strawberries and real lemons, this lemonade is the perfect balance of sweet and tart. It comes together in just 15 minutes and disappears fast on hot days.'
    prep = '10 minutes'; cook = '5 minutes'; total = '15 minutes'; servings = '6 servings (about 6 cups)'
    ingredients = @(
      '1 lb (450 g) fresh strawberries, hulled'
      '1 cup fresh lemon juice (about 6 lemons)'
      '3/4 cup granulated sugar'
      '5 cups cold water'
      'Ice, for serving'
      'Fresh mint leaves, for garnish'
    )
    instructions = @(
      'Blend the strawberries with 1 cup of the water until smooth. Strain through a fine sieve if you prefer a pulp-free lemonade.'
      'In a small saucepan, heat 1 cup of water with the sugar, stirring, until the sugar dissolves. Let cool for 5 minutes.'
      'In a large pitcher, combine the strawberry puree, simple syrup and lemon juice.'
      'Add the remaining 3 cups of cold water and stir well. Refrigerate until chilled, or serve immediately over ice.'
      'Garnish each glass with a strawberry and a sprig of mint.'
    )
    notes = @(
      'Use honey instead of sugar: dissolve 1/2 cup of honey in the warm water.'
      'Swap the last cup of water for sparkling water to serve it fizzy.'
      'Keeps in the fridge for up to 3 days â€” stir before serving.'
    )
    related = @('mango-iced-green-tea.html','fluffy-buttermilk-pancakes.html','caprese-skewers.html')
  }
  @{
    file = 'mango-iced-green-tea.html'
    catFile = 'drinks'
    metaDesc = 'Fragrant iced mango green tea sweetened with ripe mango. A refreshing homemade drink ready in 20 minutes.'
    keywords = 'mango iced tea, green tea drink, homemade iced tea'
    intro = 'Ripe mango, fragrant green tea and a touch of honey make this iced tea wonderfully refreshing. It is naturally sweet, easy to make and ready in about 20 minutes.'
    prep = '10 minutes'; cook = '5 minutes'; total = '20 minutes'; servings = '4 servings'
    ingredients = @(
      '4 cups water'
      '4 green tea bags'
      '2 ripe mangoes (about 2 cups cubed)'
      '2 tablespoons honey, or to taste'
      '1 tablespoon fresh lime juice'
      'Ice, for serving'
      'Lime slices, for garnish'
    )
    instructions = @(
      'Bring the water to a boil, then remove from heat. Steep the tea bags for 3 to 4 minutes. Remove the bags and let the tea cool completely.'
      'In a blender, combine the mango, honey and lime juice. Blend until completely smooth.'
      'Strain the mango puree through a fine sieve into a pitcher, pressing to extract all the juice.'
      'Stir the cooled green tea into the pitcher. Refrigerate for 30 minutes, or serve immediately over ice.'
      'Garnish each glass with a lime slice and a small cube of fresh mango.'
    )
    notes = @(
      'Frozen mango chunks work great when fresh mango is out of season.'
      'Adjust the honey depending on how sweet the mangoes are.'
      'Strain the puree well for the smoothest drink.'
    )
    related = @('fresh-strawberry-lemonade.html','no-bake-strawberry-cheesecake.html','fluffy-buttermilk-pancakes.html')
  }
  @{
    file = 'banana-oat-pancakes.html'
    catFile = 'breakfast'
    metaDesc = 'Fluffy banana oat pancakes made in a blender with ripe bananas and rolled oats. A healthy, naturally sweet breakfast ready in 25 minutes.'
    keywords = 'banana oat pancakes, healthy pancakes, blender pancakes'
    intro = 'Made right in the blender with ripe bananas, oats and eggs, these pancakes are naturally sweet, satisfying and secretly healthy. They whip up in about 25 minutes.'
    prep = '10 minutes'; cook = '15 minutes'; total = '25 minutes'; servings = '8 pancakes (4 servings)'
    ingredients = @(
      '2 ripe bananas'
      '1 cup rolled oats'
      '2 large eggs'
      '1/2 cup milk'
      '1 teaspoon baking powder'
      '1/2 teaspoon ground cinnamon'
      '1/4 teaspoon salt'
      '1 teaspoon vanilla extract'
      'Butter or oil, for the skillet'
      'Maple syrup and banana slices, for serving'
    )
    instructions = @(
      'Place the bananas, oats, eggs, milk, baking powder, cinnamon, salt and vanilla in a blender. Blend until completely smooth.'
      'Let the batter rest for 5 minutes while you heat a nonstick skillet over medium heat.'
      'Lightly butter the skillet. Pour 1/4 cup of batter per pancake and cook until bubbles form on the surface, about 2 to 3 minutes.'
      'Flip and cook 1 to 2 minutes more until golden and cooked through.'
      'Serve warm with maple syrup, extra banana slices and a dusting of cinnamon.'
    )
    notes = @(
      'The batter should be thick but pourable — add a splash of milk only if it is too thick to spread.'
      'Use certified gluten-free oats for a gluten-free version.'
      'Leftover pancakes freeze well for up to 2 months. Reheat in a toaster.'
    )
    related = @('fluffy-buttermilk-pancakes.html','berry-yogurt-parfait.html','fresh-strawberry-lemonade.html')
  }
  @{
    file = 'berry-yogurt-parfait.html'
    catFile = 'breakfast'
    metaDesc = 'Greek yogurt berry parfait with crunchy granola and fresh berries. A 10-minute breakfast or snack that is as pretty as it is tasty.'
    keywords = 'yogurt parfait, berry parfait, healthy breakfast'
    intro = 'Creamy Greek yogurt, juicy berries and crunchy granola layered into a parfait that tastes like dessert. It takes about 10 minutes to assemble — a perfect make-ahead breakfast.'
    prep = '10 minutes'; cook = '0 minutes'; total = '10 minutes'; servings = '4 parfaits'
    ingredients = @(
      '3 cups plain Greek yogurt'
      '2 tablespoons honey'
      '1 teaspoon vanilla extract'
      '2 cups mixed fresh berries (strawberries, blueberries, raspberries)'
      '1 1/2 cups granola'
      'Fresh mint leaves, for garnish'
    )
    instructions = @(
      'In a bowl, whisk the Greek yogurt with the honey and vanilla until smooth.'
      'Spoon a layer of yogurt into each of 4 glasses, followed by a layer of berries and a sprinkle of granola.'
      'Repeat the layers, finishing with a few berries and a final sprinkle of granola on top.'
      'Garnish with mint and serve immediately, or chill until ready to eat.'
    )
    notes = @(
      'Layer the parfaits up to 1 to 2 hours ahead, but add the granola at the last minute so it stays crunchy.'
      'Swap in whatever fruit is in season — peaches, mango and kiwi all work beautifully.'
      'Use coconut or soy yogurt for a dairy-free version.'
    )
    related = @('banana-oat-pancakes.html','fluffy-buttermilk-pancakes.html','fresh-strawberry-lemonade.html')
  }
  @{
    file = 'quinoa-veggie-bowl.html'
    catFile = 'lunch'
    metaDesc = 'A colorful quinoa veggie bowl with roasted vegetables and creamy lemon tahini dressing. Healthy, hearty and ready in 30 minutes.'
    keywords = 'quinoa bowl, veggie bowl, healthy lunch'
    intro = 'Fluffy quinoa topped with roasted vegetables and drizzled with a creamy lemon tahini dressing. This hearty grain bowl is easy to customize and great for meal prep.'
    prep = '15 minutes'; cook = '15 minutes'; total = '30 minutes'; servings = '4 bowls'
    ingredients = @(
      '1 cup quinoa, rinsed'
      '2 cups water'
      '1 medium sweet potato, cubed'
      '1 red bell pepper, sliced'
      '1 zucchini, sliced into half-moons'
      '2 tablespoons olive oil'
      '1/2 teaspoon salt'
      '1/4 teaspoon black pepper'
      '1 cup canned chickpeas, drained and rinsed'
      '1/4 cup tahini'
      '2 tablespoons fresh lemon juice'
      '2 tablespoons warm water'
      '1 garlic clove, minced'
      'Fresh parsley, for garnish'
    )
    instructions = @(
      'Combine the quinoa and water in a saucepan. Bring to a boil, cover, reduce to a simmer and cook 15 minutes. Remove from heat and let stand 5 minutes, then fluff with a fork.'
      'Preheat the oven to 425°F. Toss the sweet potato, bell pepper and zucchini with the olive oil, salt and pepper. Roast for 12 minutes.'
      'Add the chickpeas to the baking sheet and roast 8 minutes more, until the vegetables are tender and lightly charred.'
      'Whisk the tahini, lemon juice, warm water and garlic until smooth and pourable, adding more water if needed.'
      'Divide the quinoa between 4 bowls and top with the roasted vegetables and chickpeas. Drizzle with the tahini dressing and garnish with parsley.'
    )
    notes = @(
      'Swap the quinoa for rice, farro or couscous if you prefer.'
      'Great for meal prep — store the bowls and dressing separately for up to 3 days.'
      'Add grilled chicken, tofu or a boiled egg for extra protein.'
    )
    related = @('grilled-chicken-caesar-salad.html','turkey-avocado-wrap.html','tomato-basil-soup-grilled-cheese.html')
  }
  @{
    file = 'turkey-avocado-wrap.html'
    catFile = 'lunch'
    metaDesc = 'A fresh turkey avocado wrap with crisp veggies and creamy avocado spread. The perfect quick lunch, ready in 15 minutes.'
    keywords = 'turkey wrap, avocado wrap, quick lunch'
    intro = 'A light and satisfying wrap with juicy turkey, creamy avocado and crunchy vegetables. It comes together in about 15 minutes — great for lunches on the go.'
    prep = '15 minutes'; cook = '0 minutes'; total = '15 minutes'; servings = '4 wraps'
    ingredients = @(
      '4 large flour tortillas'
      '8 oz (225 g) sliced turkey breast'
      '2 ripe avocados'
      '2 tablespoons Greek yogurt'
      '1 tablespoon lime juice'
      '1/4 teaspoon salt'
      '1 cup shredded romaine lettuce'
      '1 cup shredded carrots'
      '1/2 red bell pepper, thinly sliced'
      '1/4 cup crumbled feta cheese'
    )
    instructions = @(
      'In a bowl, mash the avocados with the Greek yogurt, lime juice and salt until creamy.'
      'Spread the avocado mixture evenly over each tortilla, leaving a small border at the edges.'
      'Layer the turkey, romaine, carrots and bell pepper on each wrap, then sprinkle with feta.'
      'Fold in the sides and roll each wrap tightly. Slice in half on the diagonal and serve.'
    )
    notes = @(
      'Toast the assembled wraps in a dry skillet for 1 minute per side for a crisp exterior.'
      'Use lettuce leaves instead of tortillas for a low-carb version.'
      'Do not overstuff — a lighter filling rolls more easily and keeps its shape.'
    )
    related = @('grilled-chicken-caesar-salad.html','quinoa-veggie-bowl.html','tomato-basil-soup-grilled-cheese.html')
  }
  @{
    file = 'creamy-tuscan-chicken.html'
    catFile = 'dinner'
    metaDesc = 'Creamy Tuscan chicken with sun-dried tomatoes and spinach in a rich garlic cream sauce. An impressive one-pan dinner in 35 minutes.'
    keywords = 'creamy tuscan chicken, one pan dinner, creamy garlic chicken'
    intro = 'Golden chicken breasts simmered in a creamy garlic sauce with sun-dried tomatoes and spinach. One pan, 35 minutes, and a sauce you will want to mop up with bread.'
    prep = '10 minutes'; cook = '25 minutes'; total = '35 minutes'; servings = '4 servings'
    difficulty = 'Medium'
    ingredients = @(
      '4 boneless, skinless chicken breasts'
      '1 teaspoon salt'
      '1/2 teaspoon black pepper'
      '1 teaspoon Italian seasoning'
      '2 tablespoons olive oil'
      '3 garlic cloves, minced'
      '1/2 cup sun-dried tomatoes, chopped'
      '1 cup heavy cream'
      '1/2 cup chicken broth'
      '1/2 cup grated parmesan cheese'
      '3 cups fresh spinach'
      '1 tablespoon chopped fresh parsley'
    )
    instructions = @(
      'Season the chicken on both sides with salt, pepper and Italian seasoning.'
      'Heat the olive oil in a large skillet over medium-high heat. Cook the chicken 5 to 6 minutes per side until golden and cooked through. Transfer to a plate.'
      'Reduce the heat to medium. Add the garlic and sun-dried tomatoes and cook 1 minute until fragrant.'
      'Pour in the heavy cream and chicken broth, scraping up any browned bits. Simmer gently for 3 to 4 minutes until slightly thickened.'
      'Stir in the parmesan until melted, then add the spinach and cook until just wilted, about 1 minute.'
      'Return the chicken to the skillet and spoon the sauce over the top. Simmer 2 to 3 minutes, then garnish with parsley and serve.'
    )
    notes = @(
      'Chicken thighs are juicier and more forgiving — use them if you like.'
      'Use coconut cream instead of heavy cream for a dairy-free version.'
      'The sauce is delicious over pasta, rice, or creamy mashed potatoes.'
    )
    related = @('one-pot-chicken-stir-fry.html','lemon-herb-baked-salmon.html','tomato-basil-soup-grilled-cheese.html')
  }
  @{
    file = 'vegetable-fried-rice.html'
    catFile = 'dinner'
    metaDesc = 'Better-than-takeout vegetable fried rice made in one pan in 25 minutes. A great way to use leftover rice and odds-and-ends veggies.'
    keywords = 'vegetable fried rice, easy fried rice, one pan dinner'
    intro = 'Crisp vegetables, fluffy rice and a savory sesame-soy sauce — all in one pan in about 25 minutes. The perfect way to use up leftover rice.'
    prep = '10 minutes'; cook = '15 minutes'; total = '25 minutes'; servings = '4 servings'
    ingredients = @(
      '4 cups cooked rice, chilled'
      '2 tablespoons vegetable oil'
      '3 large eggs, beaten'
      '1 cup frozen peas and carrots'
      '1/2 small onion, diced'
      '3 garlic cloves, minced'
      '3 tablespoons soy sauce'
      '1 tablespoon sesame oil'
      '2 green onions, sliced'
      '1/2 teaspoon white pepper'
    )
    instructions = @(
      'Heat the vegetable oil in a large wok or skillet over high heat. Pour in the beaten eggs and scramble until just set. Transfer to a plate.'
      'Add the onion and garlic to the wok and stir-fry for 1 minute. Add the peas and carrots and cook 2 minutes more.'
      'Add the chilled rice, breaking up any clumps with your spatula. Stir-fry for 3 to 4 minutes until heated through and lightly toasted.'
      'Pour the soy sauce and sesame oil around the edge of the wok and toss to coat everything evenly.'
      'Return the eggs to the wok, add the green onions and white pepper, toss once more and serve hot.'
    )
    notes = @(
      'Cold, day-old rice is the secret to great fried rice — fresh rice turns mushy.'
      'Add cooked shrimp, chicken or scrambled tofu for a heartier meal.'
      'Use tamari instead of soy sauce for a gluten-free version.'
    )
    related = @('one-pot-chicken-stir-fry.html','creamy-tuscan-chicken.html','quinoa-veggie-bowl.html')
  }
  @{
    file = 'classic-banana-bread.html'
    catFile = 'desserts'
    metaDesc = 'The best classic banana bread — moist, tender and full of ripe banana flavor. An easy recipe ready in just over an hour.'
    keywords = 'banana bread, easy baking, moist banana bread'
    intro = 'This classic banana bread is moist, tender and packed with ripe banana flavor. The perfect use for those spotty bananas sitting on your counter.'
    prep = '15 minutes'; cook = '55 minutes'; total = '1 hour 10 minutes'; servings = '1 loaf (10 slices)'
    ingredients = @(
      '3 ripe bananas, mashed (about 1 1/2 cups)'
      '1/2 cup unsalted butter, melted'
      '3/4 cup granulated sugar'
      '2 large eggs'
      '1 teaspoon vanilla extract'
      '1 1/2 cups all-purpose flour'
      '1 teaspoon baking soda'
      '1/2 teaspoon salt'
      '1/2 teaspoon ground cinnamon'
      '1/2 cup walnuts or chocolate chips'
    )
    instructions = @(
      'Preheat the oven to 350°F. Grease a 9x5-inch loaf pan.'
      'In a large bowl, whisk the melted butter, sugar, eggs and vanilla until smooth. Stir in the mashed bananas.'
      'In a separate bowl, whisk the flour, baking soda, salt and cinnamon. Fold the dry ingredients into the banana mixture until just combined.'
      'Fold in the walnuts or chocolate chips.'
      'Pour the batter into the prepared pan and bake for 50 to 60 minutes, until a toothpick inserted in the center comes out clean.'
      'Cool in the pan for 10 minutes, then transfer to a wire rack to finish cooling.'
    )
    notes = @(
      'The darker and spottier the bananas, the more flavor your bread will have.'
      'Do not overmix — stir just until the flour disappears for a tender crumb.'
      'Fully cooled banana bread slices freeze beautifully for up to 3 months.'
    )
    related = @('classic-chocolate-chip-cookies.html','lemon-bars.html','no-bake-strawberry-cheesecake.html')
  }
  @{
    file = 'lemon-bars.html'
    catFile = 'desserts'
    metaDesc = 'Bright, tangy lemon bars with a buttery shortbread crust and silky lemon curd. An easy, impressive dessert in about an hour.'
    keywords = 'lemon bars, lemon dessert, shortbread'
    intro = 'Tangy-sweet lemon curd over a buttery shortbread crust — these lemon bars are bright, simple and always a crowd favorite.'
    prep = '20 minutes'; cook = '35 minutes'; total = '1 hour'; servings = '16 bars'
    difficulty = 'Medium'
    ingredients = @(
      '1 1/2 cups all-purpose flour'
      '1/2 cup powdered sugar'
      '3/4 cup cold butter, cubed'
      '1/4 teaspoon salt'
      '4 large eggs'
      '1 1/3 cups granulated sugar'
      '1/2 cup fresh lemon juice'
      '2 tablespoons lemon zest'
      '1/4 cup all-purpose flour'
      '1/2 teaspoon baking powder'
      'Powdered sugar, for dusting'
    )
    instructions = @(
      'Preheat the oven to 350°F. Line a 9x13-inch baking dish with parchment paper.'
      'Pulse the flour, powdered sugar, cold butter and salt in a food processor until the mixture forms fine crumbs. Press firmly into the bottom of the dish.'
      'Bake the crust for 18 minutes until lightly golden. Cool for 5 minutes while you make the filling.'
      'Whisk the eggs and granulated sugar together, then whisk in the lemon juice and zest. Add the flour and baking powder and whisk until smooth.'
      'Pour the filling over the crust and bake for 20 to 25 minutes, until the center is set but still slightly jiggly.'
      'Cool completely, then chill for at least 1 hour. Dust generously with powdered sugar and cut into bars.'
    )
    notes = @(
      'Chilling before slicing gives the cleanest edges — run a knife under hot water between cuts.'
      'Strain the lemon juice to remove seeds for a silky filling.'
      'Keep the bars refrigerated for up to 4 days.'
    )
    related = @('classic-banana-bread.html','classic-chocolate-chip-cookies.html','no-bake-strawberry-cheesecake.html')
  }
  @{
    file = 'spinach-artichoke-dip.html'
    catFile = 'appetizers'
    metaDesc = 'Creamy baked spinach artichoke dip with melty cheese and crispy bread for dipping. A party classic in 30 minutes.'
    keywords = 'spinach artichoke dip, party dip, appetizer'
    intro = 'Creamy, cheesy and full of spinach and artichokes — this baked dip is the party appetizer everyone crowds around. Ready in about 30 minutes.'
    prep = '10 minutes'; cook = '20 minutes'; total = '30 minutes'; servings = '6 servings'
    ingredients = @(
      '10 oz (285 g) frozen spinach, thawed and squeezed dry'
      '1 can (14 oz) artichoke hearts, drained and chopped'
      '8 oz (225 g) cream cheese, softened'
      '1/2 cup sour cream'
      '1/2 cup mayonnaise'
      '1 cup shredded mozzarella cheese'
      '1/2 cup grated parmesan cheese'
      '2 garlic cloves, minced'
      '1/4 teaspoon salt'
      '1/4 teaspoon black pepper'
      'Pinch of cayenne pepper'
      'Bread, crackers or chips, for serving'
    )
    instructions = @(
      'Preheat the oven to 375°F. Lightly grease a small baking dish.'
      'In a large bowl, mix the spinach, artichoke hearts, cream cheese, sour cream, mayonnaise, mozzarella, parmesan, garlic, salt, pepper and cayenne until well combined.'
      'Transfer the mixture to the baking dish and smooth the top. Sprinkle with a little extra mozzarella and parmesan.'
      'Bake for 20 to 25 minutes, until hot, bubbly and golden on top.'
      'Rest for 5 minutes, then serve warm with bread, crackers or tortilla chips.'
    )
    notes = @(
      'Squeeze the spinach very dry — extra water makes the dip runny.'
      'Assemble the dip up to a day ahead and bake just before serving.'
      'Serve with pita chips, baguette slices or crisp vegetables.'
    )
    related = @('garlic-parmesan-chicken-wings.html','loaded-nachos.html','caprese-skewers.html')
  }
  @{
    file = 'loaded-nachos.html'
    catFile = 'appetizers'
    metaDesc = 'Loaded nachos piled high with melted cheese, beans, jalapeños and fresh toppings. The ultimate easy appetizer in 20 minutes.'
    keywords = 'loaded nachos, party food, easy appetizer'
    intro = 'A sheet pan of crispy tortilla chips buried under melted cheese, seasoned beans and fresh toppings. Easy, fast and dangerously snackable.'
    prep = '10 minutes'; cook = '10 minutes'; total = '20 minutes'; servings = '4 servings'
    ingredients = @(
      '1 large bag tortilla chips'
      '2 cups shredded cheddar and Monterey Jack blend'
      '1 can (15 oz) black beans, drained and rinsed'
      '1/2 small red onion, finely diced'
      '1 jalapeño, thinly sliced'
      '1/2 cup cherry tomatoes, diced'
      '1 ripe avocado, diced'
      '1/4 cup sour cream'
      '2 tablespoons chopped fresh cilantro'
      'Lime wedges, for serving'
    )
    instructions = @(
      'Preheat the oven to 400°F. Line a baking sheet with foil or parchment.'
      'Spread the tortilla chips in a single layer on the baking sheet.'
      'Scatter the black beans over the chips, then cover evenly with the shredded cheese.'
      'Bake for 8 to 10 minutes, until the cheese is melted and bubbling.'
      'Top with the red onion, jalapeño, tomatoes and avocado. Dollop with sour cream, garnish with cilantro and serve immediately with lime wedges.'
    )
    notes = @(
      'Arrange the chips in a single layer so every chip gets cheesy.'
      'Add seasoned ground beef or pulled chicken for a heartier version.'
      'Nachos are best right out of the oven — the toppings go on after baking so they stay fresh.'
    )
    related = @('spinach-artichoke-dip.html','garlic-parmesan-chicken-wings.html','caprese-skewers.html')
  }
  @{
    file = 'watermelon-mint-cooler.html'
    catFile = 'drinks'
    metaDesc = 'A refreshing watermelon mint cooler made with just four ingredients. The perfect summer drink in 10 minutes.'
    keywords = 'watermelon drink, mint cooler, summer drink'
    intro = 'Juicy watermelon blended with lime and fresh mint makes the most refreshing summer drink — no added sugar needed. Ready in 10 minutes.'
    prep = '10 minutes'; cook = '0 minutes'; total = '10 minutes'; servings = '4 servings'
    ingredients = @(
      '6 cups cubed seedless watermelon'
      '2 tablespoons fresh lime juice'
      '10 fresh mint leaves, plus more for garnish'
      '1 cup cold water'
      'Ice, for serving'
      '1/2 cup sparkling water (optional)'
    )
    instructions = @(
      'Place the watermelon, lime juice, mint and cold water in a blender and blend until completely smooth.'
      'Strain through a fine sieve for a silky drink, if desired.'
      'Chill for 30 minutes, or serve immediately over ice.'
      'Top each glass with a splash of sparkling water for a little fizz, if you like.'
      'Garnish with fresh mint and serve cold.'
    )
    notes = @(
      'Use frozen watermelon chunks for a slushy, smoothie-like texture.'
      'If the watermelon is not at its sweetest, add a tablespoon of honey to taste.'
      'Keeps in the fridge for up to 2 days — stir or shake before serving.'
    )
    related = @('fresh-strawberry-lemonade.html','iced-matcha-latte.html','mango-iced-green-tea.html')
  }
  @{
    file = 'iced-matcha-latte.html'
    catFile = 'drinks'
    metaDesc = 'A creamy homemade iced matcha latte with perfectly whisked matcha, milk and a touch of sweetener. Ready in 10 minutes.'
    keywords = 'iced matcha latte, matcha drink, homemade latte'
    intro = 'Creamy milk and vibrant green matcha over ice — this cafe-style iced matcha latte is easy to make at home in about 10 minutes.'
    prep = '10 minutes'; cook = '0 minutes'; total = '10 minutes'; servings = '2 servings'
    ingredients = @(
      '2 teaspoons ceremonial-grade matcha powder'
      '1/4 cup hot water (about 175°F)'
      '2 tablespoons honey or maple syrup'
      '2 cups milk (or oat milk)'
      '1 teaspoon vanilla extract'
      'Ice, for serving'
    )
    instructions = @(
      'Sift the matcha into a small bowl. Whisk in the hot water in a zigzag motion until the matcha is fully dissolved and frothy.'
      'Stir the honey and vanilla into the matcha mixture until dissolved.'
      'Fill two tall glasses with ice. Pour the milk three-quarters of the way up each glass.'
      'Top with the matcha mixture and stir gently to create a marbled effect. Serve immediately.'
    )
    notes = @(
      'Whisking in a W or zigzag motion creates the frothiest matcha without a special tool.'
      'Oat milk is the creamiest non-dairy option for this latte.'
      'Make it ahead and shake with ice in a sealed jar for a quick grab-and-go version.'
    )
    related = @('mango-iced-green-tea.html','fresh-strawberry-lemonade.html','watermelon-mint-cooler.html')
  }
)

$catNames = @{ breakfast='Breakfast'; lunch='Lunch'; dinner='Dinner'; desserts='Desserts'; appetizers='Appetizers'; drinks='Drinks' }

function New-NutritionRows($r) {
  $n = $r.nutrition
  $labels = @(
    @('Calories','calories'), @('Carbohydrates','carbs'), @('Protein','protein'), @('Fat','fat'),
    @('Saturated Fat','satFat'), @('Cholesterol','cholesterol'), @('Sodium','sodium'), @('Fiber','fiber'), @('Sugar','sugar')
  )
  $html = ''
  foreach ($pair in $labels) {
    $html += "              <tr><th>$($pair[0])</th><td>$($n[$pair[1]])</td></tr>`n"
  }
  return $html.TrimEnd("`n")
}

function New-RecipeCardHtml($file, $rel) {
  $c = $cards[$file]
  $desc = $cardDescs[$file]
  $alt = $alts[$c.img]
  return @"
          <article class="recipe-card">
            <a class="thumb" href="$file">
              <img src="../assets/images/$($c.img)" alt="$alt" width="450" height="600">
              <span class="thumb-tag">$($c.tag)</span>
            </a>
            <div class="recipe-card-body">
              <h3><a href="$file">$($c.title)</a></h3>
              <p>$desc</p>
              <div class="recipe-meta">
                <span><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>$($c.time)</span>
                <span>$($c.diff)</span>
              </div>
              <a class="btn btn-ghost card-btn" href="$file">View Recipe</a>
            </div>
          </article>
"@
}

function New-RelatedHtml($files) {
  $out = ''
  foreach ($f in $files) { $out += New-RecipeCardHtml $f $false }
  return $out
}

function New-NutritionJson($n) {
  $clean = {}
  foreach ($k in $n.Keys) {
    $v = $n[$k]
    if ($k -eq 'calories') {
      $num = [regex]::Match($v, '([\d,]+)').Groups[1].Value
      $clean['calories'] = "$num"
    } else {
      $clean[$k] = "$v"
    }
  }
  return $clean
}

# --- HTML template (literal here-string: tokens use %%NAME%%) ---
$template = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>%%RECIPE_TITLE%% Recipe | Simply Tasty</title>
  <meta name="description" content="%%META_DESC%%">
  <link rel="canonical" href="%%CANONICAL%%">
  <meta property="og:type" content="article">
  <meta property="og:site_name" content="Simply Tasty">
  <meta property="og:title" content="%%RECIPE_TITLE%% Recipe">
  <meta property="og:description" content="%%META_DESC%%">
  <meta property="og:url" content="%%CANONICAL%%">
  <meta property="og:image" content="%%OG_IMAGE%%">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="%%RECIPE_TITLE%% Recipe">
  <meta name="twitter:description" content="%%META_DESC%%">
  <meta name="twitter:image" content="%%OG_IMAGE%%">
  <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Ccircle cx='32' cy='32' r='32' fill='%23c85d36'/%3E%3Ctext x='32' y='42' font-size='30' text-anchor='middle'%3E%E2%9C%96%3C/text%3E%3C/svg%3E">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700;800&family=Nunito+Sans:ital,opsz,wght@0,6..12,400;0,6..12,700;0,6..12,800;1,6..12,400&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="../assets/css/style.css">
  %%JSONLD%%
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

    <nav class="crumb" aria-label="Breadcrumb">
      <div class="container">
        <a href="../index.html">Home</a> &rsaquo; <a href="../categories/%%CAT_FILE%%.html">%%CAT_NAME%%</a> &rsaquo; <span>%%RECIPE_TITLE%%</span>
      </div>
    </nav>

    <article class="recipe-hero">
      <div class="container">
        <div class="recipe-tag-row">
          <span class="thumb-tag" style="position: static;">%%CAT_NAME%%</span>
          <span class="thumb-tag" style="position: static; background: var(--accent-soft); color: var(--accent-dark);">%%DIFFICULTY%%</span>
        </div>
        <h1>%%RECIPE_TITLE%%</h1>
        <div class="rating-row" aria-label="Recipe rating placeholder â€” replace with real ratings when available">
          <span class="stars" aria-hidden="true">&#9733;&#9733;&#9733;&#9733;&#9733;</span>
        </div>
        <p class="recipe-intro">%%INTRO%%</p>
        <div class="recipe-actions">
          <button class="btn btn-primary" id="jump-to-recipe">Jump to Recipe</button>
          <button class="btn btn-outline" onclick="window.print()">Print Recipe</button>
          <a class="btn btn-ghost" style="background:#bd081c;color:#fff;"
             href="https://www.pinterest.com/pin/create/button/?url=%%PIN_URL%%&media=%%PIN_IMG%%&description=%%PIN_DESC%%"
             target="_blank" rel="noopener">
            <svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2C6.48 2 2 6.48 2 12c0 4.24 2.64 7.86 6.36 9.31-.09-.79-.17-2.01.03-2.87.18-.78 1.18-5.02 1.18-5.02s-.3-.6-.3-1.49c0-1.39.81-2.43 1.81-2.43.86 0 1.27.64 1.27 1.41 0 .86-.55 2.15-.83 3.34-.24 1 .5 1.81 1.48 1.81 1.78 0 3.14-1.87 3.14-4.58 0-2.39-1.72-4.07-4.18-4.07-2.85 0-4.52 2.14-4.52 4.35 0 .86.33 1.78.74 2.29.08.1.09.19.07.29-.08.31-.25 1-.28 1.14-.04.19-.15.23-.34.14-1.25-.58-2.03-2.41-2.03-3.88 0-3.16 2.29-6.06 6.62-6.06 3.47 0 6.17 2.47 6.17 5.78 0 3.45-2.18 6.23-5.2 6.23-1.02 0-1.97-.53-2.3-1.15l-.62 2.38c-.23.87-.84 1.96-1.25 2.63.94.29 1.94.45 2.98.45 5.52 0 10-4.48 10-10S17.52 2 12 2z"/></svg>
            Pin it
          </a>
        </div>
        <figure class="recipe-hero-img">
          <img src="../assets/images/%%IMG%%" alt="%%IMG_ALT%%" width="1280" height="720">
        </figure>
      </div>
    </article>

    <div class="container recipe-layout" id="recipe-content">

      <div class="recipe-main">
        <nav class="toc" aria-label="Recipe sections">
          <p>In this recipe</p>
          <ul>
            <li><a href="#ingredients">Ingredients</a></li>
            <li><a href="#instructions">Instructions</a></li>
            <li><a href="#nutrition">Nutrition</a></li>
            <li><a href="#notes">Recipe Notes</a></li>
          </ul>
        </nav>

        <section class="step" id="ingredients">
          <h2><span class="num">1</span>Ingredients</h2>
          <ul class="ingredient-list">
%%INGREDIENTS%%
          </ul>
        </section>

        <section class="step" id="instructions">
          <h2><span class="num">2</span>Instructions</h2>
          <ol class="steps-list">
%%INSTRUCTIONS%%
          </ol>
        </section>

        <section class="step" id="nutrition">
          <h2><span class="num">3</span>Nutrition Information</h2>
          <table class="nutrition-table">
            <tbody>
%%NUTRITION_ROWS%%
            </tbody>
          </table>
          <p class="nutrition-note">Nutrition information is an estimate and is provided for convenience only. Values will vary based on the specific ingredients and brands you use.</p>
        </section>

        <div class="notes-box" id="notes">
          <h4>Recipe Notes</h4>
          <ul>
%%NOTES%%
          </ul>
        </div>

        <div class="share-row">
          <span class="label">Share this recipe:</span>
          <a class="share-btn share-pinterest" href="https://www.pinterest.com/pin/create/button/?url=%%PIN_URL%%&media=%%PIN_IMG%%&description=%%PIN_DESC%%" target="_blank" rel="noopener">
            <svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2C6.48 2 2 6.48 2 12c0 4.24 2.64 7.86 6.36 9.31-.09-.79-.17-2.01.03-2.87.18-.78 1.18-5.02 1.18-5.02s-.3-.6-.3-1.49c0-1.39.81-2.43 1.81-2.43.86 0 1.27.64 1.27 1.41 0 .86-.55 2.15-.83 3.34-.24 1 .5 1.81 1.48 1.81 1.78 0 3.14-1.87 3.14-4.58 0-2.39-1.72-4.07-4.18-4.07-2.85 0-4.52 2.14-4.52 4.35 0 .86.33 1.78.74 2.29.08.1.09.19.07.29-.08.31-.25 1-.28 1.14-.04.19-.15.23-.34.14-1.25-.58-2.03-2.41-2.03-3.88 0-3.16 2.29-6.06 6.62-6.06 3.47 0 6.17 2.47 6.17 5.78 0 3.45-2.18 6.23-5.2 6.23-1.02 0-1.97-.53-2.3-1.15l-.62 2.38c-.23.87-.84 1.96-1.25 2.63.94.29 1.94.45 2.98.45 5.52 0 10-4.48 10-10S17.52 2 12 2z"/></svg>
            Pinterest
          </a>
          <a class="share-btn share-facebook" href="https://www.facebook.com/sharer/sharer.php?u=%%CANONICAL_ENC%%" target="_blank" rel="noopener">
            <svg viewBox="0 0 24 24" fill="currentColor"><path d="M13.5 21v-8h2.7l.4-3.1h-3.1V7.9c0-.9.25-1.5 1.55-1.5H16.8V3.6c-.3-.04-1.3-.12-2.45-.12-2.4 0-4.05 1.47-4.05 4.17v2.33H7.6V13h2.7v8h3.2z"/></svg>
            Facebook
          </a>
          <a class="share-btn share-twitter" href="https://twitter.com/intent/tweet?url=%%CANONICAL_ENC%%&text=%%TWITTER_TEXT%%" target="_blank" rel="noopener">
            <svg viewBox="0 0 24 24" fill="currentColor"><path d="M17.7 3h3.1l-6.8 7.8L22 21h-6.3l-4.9-6.4L5.2 21H2.1l7.3-8.3L2 3h6.4l4.4 5.9L17.7 3zm-1.1 16.2h1.7L7.5 4.7H5.7l10.9 14.5z"/></svg>
            Twitter
          </a>
        </div>
      </div>

      <aside class="recipe-side">
        <div class="info-card">
          <h3><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>Time &amp; Servings</h3>
          <div class="info-grid">
            <div class="info-item"><div class="label">Prep Time</div><div class="value">%%PREP%%</div></div>
            <div class="info-item"><div class="label">Cook Time</div><div class="value">%%COOK%%</div></div>
            <div class="info-item"><div class="label">Total Time</div><div class="value">%%TOTAL%%</div></div>
            <div class="info-item"><div class="label">Servings</div><div class="value">%%SERVINGS%%</div></div>
            <div class="info-item"><div class="label">Difficulty</div><div class="value">%%DIFFICULTY%%</div></div>
            <div class="info-item"><div class="label">Category</div><div class="value">%%CAT_NAME%%</div></div>
          </div>
        </div>

        <div class="info-card" style="text-align:center;">
          <h3 style="justify-content:center;">Save for later</h3>
          <a class="share-btn share-pinterest" style="width:100%;justify-content:center;" href="https://www.pinterest.com/pin/create/button/?url=%%PIN_URL%%&media=%%PIN_IMG%%&description=%%PIN_DESC%%" target="_blank" rel="noopener">
            Save to Pinterest
          </a>
        </div>
      </aside>

    </div>

    <section class="section related" style="padding-top:0;">
      <div class="container">
        <div class="section-head">
          <span class="eyebrow">More to love</span>
          <h2>Related Recipes</h2>
        </div>
        <div class="recipe-grid">
%%RELATED%%
        </div>
      </div>
    </section>

  </main>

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
            <li><a href="../categories/breakfast.html">Breakfast</a></li>
            <li><a href="../categories/lunch.html">Lunch</a></li>
            <li><a href="../categories/dinner.html">Dinner</a></li>
            <li><a href="../categories/desserts.html">Desserts</a></li>
            <li><a href="../categories/appetizers.html">Appetizers</a></li>
            <li><a href="../categories/drinks.html">Drinks</a></li>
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

function Build-RecipePage($r) {
  $card = $cards[$r.file]
  $catName = $catNames[$r.catFile]
  $diff = if ($r.difficulty) { $r.difficulty } else { 'Easy' }
  $canonical = "$site/recipes/$($r.file)"
  $imgUrl = "$site/assets/images/$($card.img)"
  $pinUrl = [Uri]::EscapeDataString($canonical)
  $pinImg = [Uri]::EscapeDataString($imgUrl)
  $pinDesc = [Uri]::EscapeDataString("$($card.title) recipe from Simply Tasty")

  $ingHtml = ''
  foreach ($i in $r.ingredients) { $ingHtml += "            <li>$i</li>`n" }
  $stepHtml = ''
  foreach ($s in $r.instructions) { $stepHtml += "            <li>$s</li>`n" }
  $notesHtml = ''
  foreach ($n in $r.notes) { $notesHtml += "            <li>$n</li>`n" }
  $relatedHtml = New-RelatedHtml $r.related

  $nutritionValues = @{ calories = $r.nutrition.calories; carbs = $r.nutrition.carbs; protein = $r.nutrition.protein; fat = $r.nutrition.fat; satFat = $r.nutrition.satFat; cholesterol = $r.nutrition.cholesterol; sodium = $r.nutrition.sodium; fiber = $r.nutrition.fiber; sugar = $r.nutrition.sugar }
  $rowsHtml = New-NutritionRows @{ nutrition = $nutritionValues }

  $json = [PSCustomObject]@{
    '@context' = 'https://schema.org'
    '@type' = 'Recipe'
    'name' = $card.title
    'image' = @($imgUrl)
    'author' = @{ '@type' = 'Organization'; 'name' = 'Simply Tasty' }
    'publisher' = @{ '@type' = 'Organization'; 'name' = 'Simply Tasty' }
    'description' = $r.intro
    'prepTime' = (ConvertTo-Iso $r.prep)
    'cookTime' = (ConvertTo-Iso $r.cook)
    'totalTime' = (ConvertTo-Iso $r.total)
    'recipeYield' = $r.servings
    'recipeCategory' = $catName
    'recipeCuisine' = 'American'
    'keywords' = $r.keywords
    'recipeIngredient' = @($r.ingredients)
    'recipeInstructions' = @(foreach ($s in $r.instructions) { @{ '@type' = 'HowToStep'; 'text' = $s } })
    'nutrition' = @{
      '@type' = 'NutritionInformation'
      'servingSize' = '1 serving'
      'calories' = ([regex]::Match($r.nutrition.calories, '[\d,]+')).Value
      'carbohydrateContent' = $r.nutrition.carbs
      'proteinContent' = $r.nutrition.protein
      'fatContent' = $r.nutrition.fat
      'saturatedFatContent' = $r.nutrition.satFat
      'cholesterolContent' = $r.nutrition.cholesterol
      'sodiumContent' = $r.nutrition.sodium
      'fiberContent' = $r.nutrition.fiber
      'sugarContent' = $r.nutrition.sugar
    }
  }
  $jsonLd = "  <script type=`"application/ld+json`">`n" + ($json | ConvertTo-Json -Depth 10) + "`n  </script>"

  $html = $template
  $html = $html.Replace('%%RECIPE_TITLE%%', $card.title)
  $html = $html.Replace('%%META_DESC%%', $r.metaDesc)
  $html = $html.Replace('%%CANONICAL%%', $canonical)
  $html = $html.Replace('%%CANONICAL_ENC%%', [Uri]::EscapeDataString($canonical))
  $html = $html.Replace('%%OG_IMAGE%%', $imgUrl)
  $html = $html.Replace('%%JSONLD%%', $jsonLd)
  $html = $html.Replace('%%CAT_FILE%%', $r.catFile)
  $html = $html.Replace('%%CAT_NAME%%', $catName)
  $html = $html.Replace('%%DIFFICULTY%%', $diff)
  $html = $html.Replace('%%INTRO%%', $r.intro)
  $html = $html.Replace('%%IMG%%', $card.img)
  $html = $html.Replace('%%IMG_ALT%%', $alts[$card.img])
  $html = $html.Replace('%%PREP%%', $r.prep)
  $html = $html.Replace('%%COOK%%', $r.cook)
  $html = $html.Replace('%%TOTAL%%', $r.total)
  $html = $html.Replace('%%SERVINGS%%', $r.servings)
  $html = $html.Replace('%%PIN_URL%%', $pinUrl)
  $html = $html.Replace('%%PIN_IMG%%', $pinImg)
  $html = $html.Replace('%%PIN_DESC%%', $pinDesc)
  $html = $html.Replace('%%TWITTER_TEXT%%', [Uri]::EscapeDataString("$($card.title) recipe"))
  $html = $html.Replace('%%INGREDIENTS%%', $ingHtml.TrimEnd("`n"))
  $html = $html.Replace('%%INSTRUCTIONS%%', $stepHtml.TrimEnd("`n"))
  $html = $html.Replace('%%NOTES%%', $notesHtml.TrimEnd("`n"))
  $html = $html.Replace('%%NUTRITION_ROWS%%', $rowsHtml)
  $html = $html.Replace('%%RELATED%%', $relatedHtml.TrimEnd("`n"))

  return $html
}

function ConvertTo-Iso([string]$t) {
  $m = [regex]::Match($t, '(\d+)\s*hours?\s*(\d+)\s*minutes?')
  if ($m.Success) { return "PT$($m.Groups[1].Value)H$($m.Groups[2].Value)M" }
  $m2 = [regex]::Match($t, '(\d+)\s*minutes?')
  if ($m2.Success) { return "PT$($m2.Groups[1].Value)M" }
  $m3 = [regex]::Match($t, '(\d+)\s*hours?')
  if ($m3.Success) { return "PT$($m3.Groups[1].Value)H" }
  return 'PT0M'
}

# Per-recipe nutrition (display values)
$nutrition = @{
  'fluffy-buttermilk-pancakes.html'     = @{ calories='420 kcal'; carbs='58 g'; protein='12 g'; fat='15 g'; satFat='8 g'; cholesterol='110 mg'; sodium='680 mg'; fiber='2 g'; sugar='14 g' }
  'veggie-breakfast-burritos.html'      = @{ calories='460 kcal'; carbs='30 g'; protein='22 g'; fat='27 g'; satFat='12 g'; cholesterol='380 mg'; sodium='780 mg'; fiber='2 g'; sugar='4 g' }
  'grilled-chicken-caesar-salad.html'   = @{ calories='520 kcal'; carbs='18 g'; protein='46 g'; fat='30 g'; satFat='9 g'; cholesterol='130 mg'; sodium='950 mg'; fiber='4 g'; sugar='5 g' }
  'tomato-basil-soup-grilled-cheese.html' = @{ calories='610 kcal'; carbs='52 g'; protein='18 g'; fat='38 g'; satFat='20 g'; cholesterol='105 mg'; sodium='1150 mg'; fiber='8 g'; sugar='16 g' }
  'lemon-herb-baked-salmon.html'        = @{ calories='420 kcal'; carbs='2 g'; protein='35 g'; fat='30 g'; satFat='6 g'; cholesterol='95 mg'; sodium='420 mg'; fiber='0 g'; sugar='1 g' }
  'one-pot-chicken-stir-fry.html'       = @{ calories='480 kcal'; carbs='52 g'; protein='34 g'; fat='15 g'; satFat='3 g'; cholesterol='85 mg'; sodium='1180 mg'; fiber='4 g'; sugar='14 g' }
  'classic-chocolate-chip-cookies.html' = @{ calories='210 kcal'; carbs='27 g'; protein='3 g'; fat='11 g'; satFat='6 g'; cholesterol='28 mg'; sodium='160 mg'; fiber='1 g'; sugar='18 g' }
  'no-bake-strawberry-cheesecake.html'  = @{ calories='460 kcal'; carbs='34 g'; protein='6 g'; fat='33 g'; satFat='19 g'; cholesterol='95 mg'; sodium='300 mg'; fiber='1 g'; sugar='24 g' }
  'garlic-parmesan-chicken-wings.html'  = @{ calories='540 kcal'; carbs='2 g'; protein='38 g'; fat='41 g'; satFat='17 g'; cholesterol='185 mg'; sodium='820 mg'; fiber='0 g'; sugar='0 g' }
  'caprese-skewers.html'                = @{ calories='45 kcal'; carbs='2 g'; protein='2 g'; fat='3 g'; satFat='2 g'; cholesterol='8 mg'; sodium='75 mg'; fiber='0 g'; sugar='1 g' }
  'fresh-strawberry-lemonade.html'      = @{ calories='120 kcal'; carbs='31 g'; protein='1 g'; fat='0 g'; satFat='0 g'; cholesterol='0 mg'; sodium='5 mg'; fiber='2 g'; sugar='27 g' }
  'mango-iced-green-tea.html'           = @{ calories='90 kcal'; carbs='23 g'; protein='1 g'; fat='0 g'; satFat='0 g'; cholesterol='0 mg'; sodium='10 mg'; fiber='2 g'; sugar='21 g' }
  'banana-oat-pancakes.html'            = @{ calories='210 kcal'; carbs='34 g'; protein='7 g'; fat='6 g'; satFat='2 g'; cholesterol='95 mg'; sodium='210 mg'; fiber='3 g'; sugar='11 g' }
  'berry-yogurt-parfait.html'           = @{ calories='320 kcal'; carbs='40 g'; protein='18 g'; fat='10 g'; satFat='3 g'; cholesterol='10 mg'; sodium='110 mg'; fiber='4 g'; sugar='22 g' }
  'quinoa-veggie-bowl.html'             = @{ calories='430 kcal'; carbs='52 g'; protein='14 g'; fat='20 g'; satFat='3 g'; cholesterol='0 mg'; sodium='480 mg'; fiber='10 g'; sugar='8 g' }
  'turkey-avocado-wrap.html'            = @{ calories='420 kcal'; carbs='38 g'; protein='26 g'; fat='20 g'; satFat='5 g'; cholesterol='45 mg'; sodium='980 mg'; fiber='7 g'; sugar='5 g' }
  'creamy-tuscan-chicken.html'          = @{ calories='540 kcal'; carbs='9 g'; protein='42 g'; fat='38 g'; satFat='19 g'; cholesterol='190 mg'; sodium='820 mg'; fiber='1 g'; sugar='4 g' }
  'vegetable-fried-rice.html'           = @{ calories='410 kcal'; carbs='55 g'; protein='12 g'; fat='16 g'; satFat='3 g'; cholesterol='140 mg'; sodium='890 mg'; fiber='4 g'; sugar='6 g' }
  'classic-banana-bread.html'           = @{ calories='280 kcal'; carbs='40 g'; protein='4 g'; fat='12 g'; satFat='6 g'; cholesterol='60 mg'; sodium='280 mg'; fiber='2 g'; sugar='22 g' }
  'lemon-bars.html'                     = @{ calories='220 kcal'; carbs='34 g'; protein='4 g'; fat='8 g'; satFat='5 g'; cholesterol='70 mg'; sodium='120 mg'; fiber='0 g'; sugar='24 g' }
  'spinach-artichoke-dip.html'          = @{ calories='380 kcal'; carbs='8 g'; protein='13 g'; fat='32 g'; satFat='16 g'; cholesterol='90 mg'; sodium='640 mg'; fiber='2 g'; sugar='3 g' }
  'loaded-nachos.html'                  = @{ calories='520 kcal'; carbs='48 g'; protein='18 g'; fat='30 g'; satFat='12 g'; cholesterol='55 mg'; sodium='780 mg'; fiber='8 g'; sugar='4 g' }
  'watermelon-mint-cooler.html'         = @{ calories='70 kcal'; carbs='17 g'; protein='1 g'; fat='0 g'; satFat='0 g'; cholesterol='0 mg'; sodium='5 mg'; fiber='1 g'; sugar='14 g' }
  'iced-matcha-latte.html'              = @{ calories='150 kcal'; carbs='18 g'; protein='8 g'; fat='5 g'; satFat='3 g'; cholesterol='20 mg'; sodium='110 mg'; fiber='0 g'; sugar='16 g' }
}

foreach ($r in $recipes) {
  $r.nutrition = $nutrition[$r.file]
  $page = Build-RecipePage $r
  $out = Join-Path (Join-Path $outDir 'recipes') $r.file
  [System.IO.File]::WriteAllText($out, $page, (New-Object System.Text.UTF8Encoding($true)))
  Write-Output "Generated $out"
}
