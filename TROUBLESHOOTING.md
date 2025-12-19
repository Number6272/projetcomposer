# Guide de dépannage - Installation Symfony

## Problème : Erreurs de sécurité Composer

### Symptôme
```
Problem 1
  - Root composer.json requires symfony/runtime 7.0.*, found symfony/runtime[...] 
    but these were not loaded, because they are affected by security advisories
```

### Solutions

#### Solution 1 : Mettre à jour vers les versions corrigées (RECOMMANDÉ)
Le fichier `composer.json` a été mis à jour pour utiliser Symfony 7.1+ qui corrige ces vulnérabilités.

```bash
composer update
```

#### Solution 2 : Ignorer temporairement les avertissements (DÉCONSEILLÉ en production)
```bash
composer install --ignore-platform-reqs
```

Ou ajoutez dans votre `composer.json` :
```json
{
    "config": {
        "audit": {
            "abandoned": "report"
        }
    }
}
```

#### Solution 3 : Installation manuelle sans Composer
Si vous ne pouvez pas utiliser Composer :

1. Téléchargez manuellement les packages depuis packagist.org
2. Ou utilisez l'installation minimale avec SQLite (voir ci-dessous)

## Installation alternative - Sans Composer

### Prérequis
- PHP 8.1+
- Extension SQLite activée

### Étapes

1. **Configurer la base de données**
   Éditez `.env` :
   ```
   DATABASE_URL="sqlite:///%kernel.project_dir%/var/data.db"
   ```

2. **Créer les répertoires nécessaires**
   ```bash
   mkdir -p var/cache var/log var/data
   chmod -R 777 var/
   ```

3. **Créer la base de données manuellement**
   ```bash
   php -r "new PDO('sqlite:var/data.db');"
   ```

4. **Créer les tables**
   Exécutez le SQL suivant dans `var/data.db` :
   
   ```sql
   CREATE TABLE user (
       id INTEGER PRIMARY KEY AUTOINCREMENT,
       email VARCHAR(180) NOT NULL UNIQUE,
       roles TEXT NOT NULL DEFAULT '[]',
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

5. **Lancer le serveur**
   ```bash
   php -S localhost:8000 -t public/
   ```

## Autres problèmes courants

### Erreur : Class not found

**Solution** :
```bash
composer dump-autoload
```

### Erreur : Permission denied sur /var

**Solution** :
```bash
chmod -R 777 var/
```

### Erreur : Unable to create cache directory

**Solution** :
```bash
mkdir -p var/cache var/log
chmod -R 777 var/
```

### Base de données MySQL/MariaDB - Connexion refusée

**Solution** :
1. Vérifiez que MySQL/MariaDB est démarré
2. Vérifiez les credentials dans `.env`
3. Créez la base manuellement : `CREATE DATABASE symfony_site;`

### Symfony CLI non installé

**Alternative - Serveur PHP intégré** :
```bash
php -S localhost:8000 -t public/
```

## Versions recommandées

- **PHP** : 8.1, 8.2 ou 8.3
- **Symfony** : 7.1+ (versions sécurisées)
- **Composer** : 2.5+
- **MySQL** : 8.0+ ou MariaDB 10.5+
- **SQLite** : 3.35+

## Commandes utiles

### Vérifier la configuration PHP
```bash
php -v
php -m  # Liste des extensions
```

### Vérifier la configuration Symfony
```bash
php bin/console about
```

### Vider le cache
```bash
php bin/console cache:clear
```

### Voir toutes les routes
```bash
php bin/console debug:router
```

### Créer un utilisateur via console
```bash
php bin/console make:user
```

## Support

Si vous rencontrez d'autres problèmes :
1. Vérifiez les logs dans `var/log/`
2. Consultez la documentation Symfony : https://symfony.com/doc
3. Vérifiez les requirements : `symfony check:requirements`

## Notes importantes

### Pour le développement
- Utilisez SQLite pour plus de simplicité
- Activez le mode debug : `APP_ENV=dev` dans `.env`

### Pour la production
- Utilisez MySQL/PostgreSQL
- Désactivez le debug : `APP_ENV=prod`
- Changez `APP_SECRET`
- Configurez un vrai serveur SMTP pour les emails
- Utilisez HTTPS
- Optimisez l'autoloader : `composer dump-autoload --optimize`

## Checklist d'installation réussie

- [ ] Composer install sans erreur
- [ ] Base de données créée
- [ ] Migrations exécutées
- [ ] Serveur lancé
- [ ] Page d'accueil accessible
- [ ] Inscription fonctionne
- [ ] Connexion fonctionne
- [ ] Création de produit fonctionne

Si tous ces points sont verts ✅, votre installation est réussie !
