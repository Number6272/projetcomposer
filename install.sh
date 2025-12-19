#!/bin/bash

# Script d'installation rapide pour le site Symfony
# Ce script configure le projet sans Composer si nécessaire

echo "🚀 Installation du site Symfony"
echo "================================"
echo ""

# Vérifier PHP
if ! command -v php &> /dev/null; then
    echo "❌ PHP n'est pas installé. Veuillez installer PHP 8.1+ d'abord."
    exit 1
fi

PHP_VERSION=$(php -v | head -n 1 | cut -d " " -f 2 | cut -d "." -f 1,2)
echo "✅ PHP version: $PHP_VERSION"

# Vérifier la version PHP
if (( $(echo "$PHP_VERSION < 8.1" | bc -l) )); then
    echo "⚠️  Attention: PHP 8.1+ est recommandé. Vous utilisez PHP $PHP_VERSION"
fi

echo ""
echo "📁 Création des répertoires nécessaires..."
mkdir -p var/cache var/log var/data
chmod -R 777 var/

echo ""
echo "🗄️  Configuration de la base de données..."
echo "Utilisation de SQLite pour plus de simplicité"

# Vérifier si .env existe
if [ ! -f .env ]; then
    echo "❌ Fichier .env manquant!"
    exit 1
fi

# Vérifier si Composer est disponible
if command -v composer &> /dev/null; then
    echo ""
    echo "📦 Installation des dépendances avec Composer..."
    composer update --no-interaction
    
    if [ $? -eq 0 ]; then
        echo "✅ Dépendances installées avec succès"
        
        # Créer la base de données
        echo ""
        echo "🗄️  Création de la base de données..."
        php bin/console doctrine:database:create --if-not-exists
        
        echo ""
        echo "🔄 Application des migrations..."
        php bin/console doctrine:migrations:migrate --no-interaction
        
        echo ""
        echo "✅ Installation terminée avec succès!"
    else
        echo "⚠️  Erreur lors de l'installation des dépendances"
        echo "Tentative d'installation manuelle..."
    fi
else
    echo "⚠️  Composer n'est pas installé"
    echo "Installation manuelle de la base de données..."
fi

# Si Composer a échoué ou n'est pas installé, créer la base manuellement
if [ ! -d "vendor" ]; then
    echo ""
    echo "📝 Création manuelle de la base de données SQLite..."
    
    # Créer la base de données
    sqlite3 var/data.db << 'EOF'
CREATE TABLE IF NOT EXISTS user (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    email VARCHAR(180) NOT NULL UNIQUE,
    roles TEXT NOT NULL DEFAULT '[]',
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    reset_token VARCHAR(100) DEFAULT NULL,
    reset_token_expires_at DATETIME DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS product (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    stock INTEGER NOT NULL,
    category VARCHAR(100),
    created_at DATETIME NOT NULL,
    updated_at DATETIME
);
EOF
    
    if [ $? -eq 0 ]; then
        echo "✅ Base de données créée avec succès"
    else
        echo "❌ Erreur lors de la création de la base de données"
        echo "Vous pouvez la créer manuellement (voir TROUBLESHOOTING.md)"
    fi
fi

echo ""
echo "🎉 Installation terminée!"
echo ""
echo "Pour démarrer le serveur, exécutez:"
echo "  php -S localhost:8000 -t public/"
echo ""
echo "Puis ouvrez votre navigateur sur:"
echo "  http://localhost:8000"
echo ""
echo "📚 Documentation disponible:"
echo "  - README.md - Guide complet"
echo "  - INSTALLATION.md - Guide d'installation"
echo "  - TROUBLESHOOTING.md - Résolution de problèmes"
echo ""
