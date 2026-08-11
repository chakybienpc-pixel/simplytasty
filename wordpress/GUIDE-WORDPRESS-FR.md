# Installation WordPress 100% gratuite — Simply Tasty

Ce guide installe WordPress sur **InfinityFree** (hébergement gratuit : PHP + MySQL, sans pub, domaine
gratuit en `.infinityfreeapp.com`), puis importe **les 24 recettes** avec leurs photos grâce au
fichier `simplytasty-import.xml` préparé dans ce dossier.

---

## Étape 1 — Créer le compte InfinityFree

1. Allez sur **https://www.infinityfree.com** et cliquez sur **Sign Up / Create Account**.
2. Entrez votre **email** (celui de votre choix), un **mot de passe fort**, et validez.
3. Vérifiez votre **email de confirmation** et connectez-vous au panneau InfinityFree.

## Étape 2 — Créer le compte d'hébergement + le domaine gratuit

1. Dans le panneau, cliquez sur **Accounts → Create Account**.
2. **Domain name** : cliquez sur **Get Free Subdomain** et choisissez par exemple :
   `simplytasty.infinityfreeapp.com`
   *(vous pourrez ensuite connecter votre propre domaine, même gratuitement, mais ce n'est pas obligatoire)*.
3. Laissez les réglages par défaut (PHP + MySQL) et validez.
   Notez les identifiants **MySQL** (nom de la base, utilisateur, mot de passe) — rangez-les.

## Étape 3 — Installer WordPress (1 clic)

1. Dans le panneau InfinityFree, ouvrez la section **Softaculous Apps Installer**.
2. Recherchez **WordPress** et cliquez sur **Install**.
3. Renseignez :
   - **Software Setup** : dernière version (laissez "latest")
   - **Admin Account** : votre futur login `/wp-admin` (ex. `admin` / mot de passe fort)
   - **Site Name** : `Simply Tasty`
   - **Site Description** : `Delicious Recipes, Made Simple`
4. Cliquez sur **Install**. En 1-2 minutes, WordPress est en ligne sur votre sous-domaine.
5. Rendez-vous sur `http://simplytasty.infinityfreeapp.com/wp-admin` (remplacez par votre nom de domaine)
   et connectez-vous.

## Étape 4 — Importer les 24 recettes

1. **Dernière version de WordPress** : menu **Extensions → Ajouter** → installez **WordPress Importer** → **Activer**.
2. Menu **Outils → Importer → WordPress** :
   - Choisissez le fichier `wordpress/simplytasty-import.xml` de ce dossier
   - Cochez **Télécharger et importer les pièces jointes** (les 24 photos seront récupérées
     automatiquement depuis le site Surge et copiées dans votre médiathèque)
   - **Auteur** : assignez à votre compte admin
   - Lancez l'import.
3. Résultat : **24 articles** publiés, avec **catégories** (Breakfast, Lunch, Dinner, Desserts,
   Appetizers, Drinks), **image à la une** et **description SEO**.

## Étape 5 — Extensions et thème gratuits

Dans **Extensions → Ajouter** :

| Extension | Rôle |
|---|---|
| **WP Recipe Maker** (version gratuite) | Affichage de recettes + schema Recipe pour Google (la version gratuite suffit) |
| **Rank Math SEO** (version gratuite) | Meta descriptions, sitemap, vérification Google Search Console |
| **WP Super Cache** ou **LiteSpeed Cache** | Accélération du site (important sur un hébergement gratuit) |

Dans **Apparence → Thèmes → Ajouter** : choisissez un thème gratuit compatible recettes :
**GeneratePress**, **Kadence**, **Astra** ou **Foodica Lite** (thème cuisine).

### Convertir les articles en vraies recettes WPRM (optionnel mais conseillé)
1. Ouvrez un article → **WP Recipe Maker → Add recipe** dans l'éditeur Gutenberg.
2. Collez-y les ingrédients/étapes (déjà formatés dans le contenu de l'article) ou utilisez
   la fonction d'import WPRM.
3. WP Recipe Maker ajoutera le schema `Recipe` (indispensable pour bien apparaître sur Google
   et Pinterest).

## Étape 6 — Réglages finaux

1. **Réglages → Général** : vérifiez le nom du site, la langue (Français ou English).
2. **Réglages → Permaliens** : choisissez **Nom de la publication** (`/%postname%/`) — meilleur pour le SEO.
3. **Rank Math → Assistant de configuration** : suivez-le (cela génère le sitemap XML).
4. Créez les pages **À propos** et **Contact** (le formulaire contact gratuit : extension
   **Contact Form 7** ou **WPForms Lite**).
5. Soumettez le sitemap dans **Google Search Console** (gratuit) : `https://votre-domaine/sitemap_index.xml`.

## Étape 7 — Newsletter gratuite (site statique et/ou WordPress)

- **Site statique Surge** : créez un compte gratuit **Formspree** (https://formspree.io),
  créez un formulaire email, puis dans `assets/js/main.js` remplacez
  `https://formspree.io/f/YOUR_FORM_ID` par l'identifiant reçu (ex. `https://formspree.io/f/abcd1234`).
  Même chose pour le formulaire de contact. (Limite gratuite : ~50 envois/mois.)
- **WordPress** : extension **MailPoet** (gratuit jusqu'à 500 abonnés) ou **Fluent Forms** pour la collecte.

---

## Limites d'InfinityFree à connaître

- **Pas de sauvegarde automatique** : exportez régulièrement (Outils → Exporter) et utilisez
  une extension de sécurité/sauvegarde gratuite (UpdraftPlus).
- **Cron planifié** : limité — les extensions qui demandent cron horaire (ex. publication
  programmée précise) peuvent être moins fiables.
- **Stockage** : 5 Go (largement suffisant) et **bande passante** ~10 Go/mois (suffisant au début).
- Si le site devient populaire, pensez à migrer vers un hébergement payant (~5 €/mois).

## Comment mettre à jour les recettes

- Les articles importés sont indépendants du site statique : modifiez-les librement dans WordPress.
- Pour re-générer le fichier d'import après une modification du site statique :
  `powershell -File wordpress\generate-wxr.ps1` puis ré-importez (choisissez "mettre à jour les articles existants").
