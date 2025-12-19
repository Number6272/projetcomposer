# Routes disponibles dans l'application

## Page principale
- **GET /** - Page d'accueil
  - Route: `app_home`
  - Controller: `HomeController::index`

## Authentification
- **GET /login** - Page de connexion
  - Route: `app_login`
  - Controller: `SecurityController::login`
  
- **POST /login** - Traitement de la connexion
  - Route: `app_login`
  - Controller: géré par le security firewall

- **GET /logout** - Déconnexion
  - Route: `app_logout`
  - Controller: géré par le security firewall

- **GET /register** - Formulaire d'inscription
  - Route: `app_register`
  - Controller: `SecurityController::register`
  
- **POST /register** - Traitement de l'inscription
  - Route: `app_register`
  - Controller: `SecurityController::register`

- **GET /forgot-password** - Demande de réinitialisation du mot de passe
  - Route: `app_forgot_password`
  - Controller: `SecurityController::forgotPassword`

- **GET /reset-password/{token}** - Réinitialisation du mot de passe
  - Route: `app_reset_password`
  - Controller: `SecurityController::resetPassword`

## Profil utilisateur (nécessite authentification)
- **GET /profile** - Affichage du profil
  - Route: `app_profile`
  - Controller: `ProfileController::index`

- **GET /profile/edit** - Formulaire de modification du profil
  - Route: `app_profile_edit`
  - Controller: `ProfileController::edit`

- **POST /profile/edit** - Traitement de la modification
  - Route: `app_profile_edit`
  - Controller: `ProfileController::edit`

- **POST /profile/delete** - Suppression du compte
  - Route: `app_profile_delete`
  - Controller: `ProfileController::delete`

## CRUD Produits
- **GET /products** - Liste des produits
  - Route: `app_product_index`
  - Controller: `ProductController::index`

- **GET /products/new** - Formulaire de création (nécessite authentification)
  - Route: `app_product_new`
  - Controller: `ProductController::new`

- **POST /products/new** - Traitement de la création (nécessite authentification)
  - Route: `app_product_new`
  - Controller: `ProductController::new`

- **GET /products/{id}** - Affichage d'un produit
  - Route: `app_product_show`
  - Controller: `ProductController::show`

- **GET /products/{id}/edit** - Formulaire de modification (nécessite authentification)
  - Route: `app_product_edit`
  - Controller: `ProductController::edit`

- **POST /products/{id}/edit** - Traitement de la modification (nécessite authentification)
  - Route: `app_product_edit`
  - Controller: `ProductController::edit`

- **POST /products/{id}/delete** - Suppression d'un produit (nécessite authentification)
  - Route: `app_product_delete`
  - Controller: `ProductController::delete`

## Contact
- **GET /contact** - Formulaire de contact
  - Route: `app_contact`
  - Controller: `ContactController::index`

- **POST /contact** - Envoi du message
  - Route: `app_contact`
  - Controller: `ContactController::index`

## Mentions légales
- **GET /legal/terms-of-use** - Conditions Générales d'Utilisation
  - Route: `app_legal_terms`
  - Controller: `LegalController::termsOfUse`

- **GET /legal/terms-of-sale** - Conditions Générales de Vente
  - Route: `app_legal_sales`
  - Controller: `LegalController::termsOfSale`

- **GET /legal/privacy-policy** - Politique de confidentialité
  - Route: `app_legal_privacy`
  - Controller: `LegalController::privacyPolicy`

- **GET /legal/about** - Qui sommes-nous ?
  - Route: `app_legal_about`
  - Controller: `LegalController::about`

## Notes importantes

### Protection CSRF
Tous les formulaires sont protégés par un token CSRF.

### Contrôle d'accès
- Routes publiques : page d'accueil, produits (lecture), contact, mentions légales
- Routes nécessitant une authentification : profil, création/modification/suppression de produits

### "Remember Me"
La fonction "Se souvenir de moi" est disponible sur la page de connexion et garde l'utilisateur connecté pendant 7 jours.
