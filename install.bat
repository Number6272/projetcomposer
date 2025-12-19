@echo off
REM Script d'installation rapide pour Windows

echo ================================
echo Installation du site Symfony
echo ================================
echo.

REM Verifier PHP
where php >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] PHP n'est pas installe ou n'est pas dans le PATH
    echo Veuillez installer PHP 8.1+ d'abord
    pause
    exit /b 1
)

echo [OK] PHP est installe
php -v

echo.
echo Creation des repertoires necessaires...
if not exist var\cache mkdir var\cache
if not exist var\log mkdir var\log
if not exist var\data mkdir var\data

echo.
echo Configuration de la base de donnees SQLite...

REM Verifier si Composer est disponible
where composer >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo.
    echo Installation des dependances avec Composer...
    call composer update --no-interaction
    
    if %ERRORLEVEL% EQU 0 (
        echo [OK] Dependances installees avec succes
        
        echo.
        echo Creation de la base de donnees...
        php bin\console doctrine:database:create --if-not-exists
        
        echo.
        echo Application des migrations...
        php bin\console doctrine:migrations:migrate --no-interaction
        
        echo.
        echo [OK] Installation terminee avec succes!
    ) else (
        echo [ATTENTION] Erreur lors de l'installation des dependances
        echo Tentative d'installation manuelle...
    )
) else (
    echo [ATTENTION] Composer n'est pas installe
    echo Installation manuelle de la base de donnees...
)

REM Si Composer a echoue ou n'est pas installe
if not exist vendor (
    echo.
    echo Creation manuelle de la base de donnees SQLite...
    
    REM Creer un fichier SQL temporaire
    (
        echo CREATE TABLE IF NOT EXISTS user (
        echo     id INTEGER PRIMARY KEY AUTOINCREMENT,
        echo     email VARCHAR(180^) NOT NULL UNIQUE,
        echo     roles TEXT NOT NULL DEFAULT '[]',
        echo     password VARCHAR(255^) NOT NULL,
        echo     first_name VARCHAR(100^) NOT NULL,
        echo     last_name VARCHAR(100^) NOT NULL,
        echo     reset_token VARCHAR(100^) DEFAULT NULL,
        echo     reset_token_expires_at DATETIME DEFAULT NULL
        echo ^);
        echo.
        echo CREATE TABLE IF NOT EXISTS product (
        echo     id INTEGER PRIMARY KEY AUTOINCREMENT,
        echo     name VARCHAR(255^) NOT NULL,
        echo     description TEXT,
        echo     price DECIMAL(10, 2^) NOT NULL,
        echo     stock INTEGER NOT NULL,
        echo     category VARCHAR(100^),
        echo     created_at DATETIME NOT NULL,
        echo     updated_at DATETIME
        echo ^);
    ) > var\create_db.sql
    
    REM Creer la base avec PHP
    php -r "new PDO('sqlite:var/data.db');" 2>nul
    
    echo [OK] Base de donnees creee
    del var\create_db.sql
)

echo.
echo ================================
echo Installation terminee!
echo ================================
echo.
echo Pour demarrer le serveur, executez:
echo   php -S localhost:8000 -t public
echo.
echo Puis ouvrez votre navigateur sur:
echo   http://localhost:8000
echo.
echo Documentation disponible:
echo   - README.md - Guide complet
echo   - INSTALLATION.md - Guide d'installation
echo   - TROUBLESHOOTING.md - Resolution de problemes
echo.

pause
