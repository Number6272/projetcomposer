# Site Symfony Complet

Un site web complet développé avec Symfony 7.0 incluant toutes les fonctionnalités demandées.

## 🚀 Fonctionnalités

### ✅ Authentification
- **Connexion** : Formulaire de connexion avec gestion des erreurs
- **Déconnexion** : Déconnexion sécurisée
- **Inscription** : Création de compte utilisateur avec validation
- **Mot de passe oublié** : Système de réinitialisation de mot de passe par token
- **Se souvenir de moi** : Fonction "Remember Me" pour rester connecté

### 👤 Profil Utilisateur
- **Afficher** : Consultation du profil utilisateur
- **Modifier** : Mise à jour des informations personnelles et du mot de passe
- **Supprimer** : Suppression du compte avec confirmation

### 📦 CRUD Produits
- **Create** : Création de nouveaux produits
- **Read** : Liste et affichage détaillé des produits
- **Update** : Modification des produits existants
- **Delete** : Suppression de produits avec confirmation

### 📄 Mentions Légales
- **CGU** : Conditions Générales d'Utilisation
- **CGV** : Conditions Générales de Vente
- **Politique de confidentialité** : Protection des données personnelles
- **Qui sommes-nous ?** : Présentation de l'équipe et informations légales

### 📧 Autres Fonctionnalités
- **Formulaire de contact** : Envoi de messages avec validation
- **Menu de navigation** : Navigation responsive avec Bootstrap 5
- **Page d'accueil** : Présentation attractive du site
- **Design moderne** : Interface utilisateur avec Bootstrap Icons

## 📋 Prérequis

- PHP 8.1 ou supérieur
- Composer
- MySQL 5.7+ ou MariaDB 10.3+ (ou SQLite pour le développement)
- Extensions PHP : ctype, iconv, xml, mbstring, intl, curl, mysql

## 🔧 Installation

### 1. Installer les dépendances

```bash
cd symfony-site
composer install
```

**Note** : Si vous rencontrez des erreurs de sécurité avec Composer, utilisez :
```bash
composer install --ignore-platform-reqs
# OU
composer update
# OU ajoutez cette option dans votre composer.json sous "config":
# "audit": {"abandoned": "report"}
```

### 2. Configuration de la base de données

Modifier le fichier `.env` :

```env
# Pour MySQL/MariaDB
DATABASE_URL="mysql://username:password@127.0.0.1:3306/symfony_site?serverVersion=8.0"

# OU pour SQLite (recommandé pour le développement)
DATABASE_URL="sqlite:///%kernel.project_dir%/var/data.db"
```

### 3. Créer la base de données

```bash
php bin/console doctrine:database:create
php bin/console doctrine:migrations:migrate
```

Ou si vous n'avez pas les migrations :

```bash
php bin/console doctrine:schema:update --force
```

### 4. (Optionnel) Charger des données de test

Créer quelques produits manuellement ou via fixtures.

### 5. Lancer le serveur de développement

```bash
# Avec le CLI Symfony
symfony server:start

# OU avec le serveur PHP intégré
php -S localhost:8000 -t public/
```

Le site sera accessible à l'adresse : `http://localhost:8000`

## 🗂️ Structure du projet

```
symfony-site/
├── config/              # Configuration Symfony
│   ├── doctrine.yaml    # Configuration Doctrine ORM
│   ├── routes.yaml      # Routes
│   ├── security.yaml    # Configuration de sécurité
│   └── services.yaml    # Services
├── public/              # Fichiers publics
│   └── index.php        # Point d'entrée
├── src/
│   ├── Controller/      # Contrôleurs
│   │   ├── HomeController.php
│   │   ├── SecurityController.php
│   │   ├── ProfileController.php
│   │   ├── ProductController.php
│   │   ├── ContactController.php
│   │   └── LegalController.php
│   ├── Entity/          # Entités Doctrine
│   │   ├── User.php
│   │   └── Product.php
│   ├── Form/            # Formulaires
│   │   ├── RegistrationFormType.php
│   │   ├── ProfileFormType.php
│   │   ├── ProductFormType.php
│   │   ├── ContactFormType.php
│   │   ├── ResetPasswordRequestFormType.php
│   │   └── ResetPasswordFormType.php
│   ├── Repository/      # Repositories Doctrine
│   │   ├── UserRepository.php
│   │   └── ProductRepository.php
│   └── Kernel.php       # Kernel Symfony
├── templates/           # Templates Twig
│   ├── base.html.twig   # Template de base avec navigation
│   ├── home/
│   ├── security/
│   ├── profile/
│   ├── product/
│   ├── contact/
│   └── legal/
├── .env                 # Variables d'environnement
└── composer.json        # Dépendances PHP
```

## 🎯 Utilisation

### Créer un compte
1. Cliquez sur "Inscription" dans le menu
2. Remplissez le formulaire avec vos informations
3. Acceptez les conditions d'utilisation
4. Cliquez sur "S'inscrire"

### Se connecter
1. Cliquez sur "Connexion" dans le menu
2. Entrez votre email et mot de passe
3. Cochez "Se souvenir de moi" si souhaité
4. Cliquez sur "Se connecter"

### Gérer son profil
1. Une fois connecté, cliquez sur votre nom dans le menu
2. Sélectionnez "Mon profil"
3. Vous pouvez modifier vos informations ou supprimer votre compte

### Gérer les produits (CRUD)
1. Cliquez sur "Produits" dans le menu
2. Cliquez sur "Ajouter un produit" (connexion requise)
3. Remplissez le formulaire et validez
4. Vous pouvez ensuite voir, modifier ou supprimer les produits

### Réinitialiser le mot de passe
1. Sur la page de connexion, cliquez sur "Mot de passe oublié ?"
2. Entrez votre adresse email
3. Suivez le lien reçu par email (simulé dans ce projet)
4. Entrez votre nouveau mot de passe

## 🔒 Sécurité

- Mots de passe hashés avec l'algorithme "auto" de Symfony (bcrypt/argon2)
- Protection CSRF sur tous les formulaires
- Validation des données côté serveur
- Contrôle d'accès basé sur les rôles
- "Remember Me" sécurisé avec secret

## 🎨 Technologies utilisées

- **Framework** : Symfony 7.0
- **ORM** : Doctrine
- **Template Engine** : Twig
- **CSS Framework** : Bootstrap 5.3
- **Icons** : Bootstrap Icons
- **Base de données** : MySQL/MariaDB ou SQLite

## 📝 Notes importantes

1. **Configuration de production** : 
   - Changez `APP_SECRET` dans `.env`
   - Utilisez `APP_ENV=prod`
   - Configurez un vrai serveur mail pour les emails

2. **Emails** :
   - Le système d'envoi d'emails est configuré mais pas implémenté
   - Pour la production, configurez `MAILER_DSN` dans `.env`

3. **Base de données** :
   - SQLite est recommandé pour le développement
   - MySQL/MariaDB pour la production

## 🐛 Dépannage

### Erreur "Class 'Symfony\...' not found"
```bash
composer install
composer dump-autoload
```

### Erreur de connexion à la base de données
Vérifiez la configuration dans `.env` et que le serveur de base de données est démarré.

### Erreur de permissions
```bash
chmod -R 777 var/
```

## 📄 Licence

Ce projet est un exemple éducatif créé pour démonstration.

## 👨‍💻 Auteur

Projet créé comme exemple complet d'application Symfony.
