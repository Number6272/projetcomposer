# Guide d'installation rapide

## 🚀 Installation automatique (RECOMMANDÉ)

### Linux / macOS
```bash
cd symfony-site
chmod +x install.sh
./install.sh
```

### Windows
```cmd
cd symfony-site
install.bat
```

Ces scripts vont automatiquement :
- Vérifier votre installation PHP
- Créer les répertoires nécessaires
- Installer les dépendances (si Composer est disponible)
- Créer la base de données
- Appliquer les migrations

---

## 📝 Installation manuelle

### 1. Avec Composer (méthode standard)

Si vous ne pouvez pas installer Composer, voici comment configurer manuellement :

#### Base de données SQLite (recommandé pour tester rapidement)

1. Modifier `.env` :
```
DATABASE_URL="sqlite:///%kernel.project_dir%/var/data.db"
```

2. Créer les répertoires nécessaires :
```bash
mkdir -p var/cache var/log var/data
chmod 777 var/
```

3. Créer manuellement la base de données SQLite :
```bash
php -r "new PDO('sqlite:var/data.db');"
```

4. Créer les tables manuellement en exécutant ce SQL :

```sql
CREATE TABLE user (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    email VARCHAR(180) NOT NULL UNIQUE,
    roles TEXT NOT NULL,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    reset_token VARCHAR(100) DEFAULT NULL,
    reset_token_expires_at DATETIME DEFAULT NULL
);

CREATE TABLE product (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    stock INTEGER NOT NULL,
    category VARCHAR(100),
    created_at DATETIME NOT NULL,
    updated_at DATETIME
);
```

### 2. Avec Composer (méthode recommandée)

```bash
cd symfony-site
composer install
php bin/console doctrine:database:create
php bin/console doctrine:migrations:migrate
```

## Lancement du serveur

### Méthode 1 : Serveur PHP intégré
```bash
cd symfony-site
php -S localhost:8000 -t public/
```

### Méthode 2 : CLI Symfony (si installé)
```bash
symfony server:start
```

## Accès au site

Ouvrez votre navigateur et accédez à : `http://localhost:8000`

## Premier compte utilisateur

Pour créer votre premier utilisateur, vous pouvez :

1. Utiliser le formulaire d'inscription sur le site
2. Ou créer un utilisateur via la console PHP :

```php
<?php
// create-user.php
require 'vendor/autoload.php';

use App\Kernel;
use Symfony\Component\PasswordHasher\Hasher\UserPasswordHasherInterface;

$kernel = new Kernel('dev', true);
$kernel->boot();
$container = $kernel->getContainer();

$entityManager = $container->get('doctrine')->getManager();
$passwordHasher = $container->get(UserPasswordHasherInterface::class);

$user = new App\Entity\User();
$user->setEmail('admin@example.com');
$user->setFirstName('Admin');
$user->setLastName('User');
$user->setPassword($passwordHasher->hashPassword($user, 'password123'));

$entityManager->persist($user);
$entityManager->flush();

echo "Utilisateur créé avec succès!\n";
```

## Vérification de l'installation

Vérifiez que tout fonctionne :
- ✅ Page d'accueil accessible
- ✅ Formulaire d'inscription fonctionne
- ✅ Connexion possible
- ✅ CRUD produits accessible
- ✅ Toutes les pages de mentions légales accessibles

## Problèmes courants

### Erreur 500 - Permissions
```bash
chmod -R 777 var/
```

### Base de données non accessible
Vérifiez votre configuration dans `.env`

### Classes non trouvées
```bash
composer dump-autoload
```

## Structure minimale requise

```
symfony-site/
├── config/
├── public/
│   └── index.php
├── src/
├── templates/
├── var/
├── .env
└── composer.json
```
