# Aperçu du site

## 🎨 Design et Interface

Le site utilise Bootstrap 5 avec un design moderne et épuré.

### Navigation (Menu)
```
┌─────────────────────────────────────────────────────────────┐
│ [🏠 Mon Site]  Accueil  Produits  Contact  Mentions légales ▼│
│                                      👤 [Connexion] [Inscription] │
└─────────────────────────────────────────────────────────────┘
```

### Page d'accueil
```
┌─────────────────────────────────────────────────────────────┐
│                                                               │
│  Bienvenue sur Mon Site Symfony !                           │
│  Un site complet avec authentification et gestion de produits│
│                                                               │
│  [➕ S'inscrire]  [🔓 Se connecter]                         │
│                                                               │
└─────────────────────────────────────────────────────────────┘

┌─────────────┐  ┌─────────────┐  ┌─────────────┐
│ 🛡️ Authentif│  │ 👤 Gestion │  │ 📦 CRUD     │
│ication      │  │ de profil   │  │ Produits    │
│ sécurisée   │  │             │  │             │
└─────────────┘  └─────────────┘  └─────────────┘
```

### Formulaire de connexion
```
┌─────────────────────────────────────┐
│ 🔓 Connexion                        │
├─────────────────────────────────────┤
│ Email:                              │
│ [_____________________________]     │
│                                     │
│ Mot de passe:                       │
│ [_____________________________]     │
│                                     │
│ ☑ Se souvenir de moi               │
│                                     │
│ [Se connecter]                      │
│                                     │
│ Mot de passe oublié ?              │
│                                     │
│ ─────────────────                  │
│ Pas encore de compte ?             │
│ [Créer un compte]                   │
└─────────────────────────────────────┘
```

### Liste des produits
```
┌─────────────────────────────────────────────────────────┐
│ 📦 Nos produits              [➕ Ajouter un produit]   │
├─────────────────────────────────────────────────────────┤
│                                                         │
│ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐     │
│ │ Produit 1   │ │ Produit 2   │ │ Produit 3   │     │
│ │ [catégorie] │ │ [catégorie] │ │ [catégorie] │     │
│ │ Description │ │ Description │ │ Description │     │
│ │             │ │             │ │             │     │
│ │ 19.99 €     │ │ 29.99 €     │ │ 39.99 €     │     │
│ │ Stock: 10   │ │ Stock: 5    │ │ Stock: 15   │     │
│ │[Voir détails]│ │[Voir détails]│ │[Voir détails]│     │
│ └─────────────┘ └─────────────┘ └─────────────┘     │
└─────────────────────────────────────────────────────────┘
```

### Profil utilisateur
```
┌───────────────────────────┐  ┌─────────────────────┐
│ 👤 Mon profil             │  │ ⚠️ Zone dangereuse  │
├───────────────────────────┤  ├─────────────────────┤
│ 👤 Prénom: Jean           │  │ Attention !         │
│ 👤 Nom: Dupont            │  │ Cette action est    │
│ 📧 Email: jean@email.com  │  │ irréversible.       │
│                           │  │                     │
│ [✏️ Modifier mon profil]  │  │ [🗑️ Supprimer mon   │
│                           │  │     compte]         │
└───────────────────────────┘  └─────────────────────┘
```

### Formulaire de contact
```
┌─────────────────────────────────────┐
│ 📧 Contactez-nous                   │
├─────────────────────────────────────┤
│ Nom:                                │
│ [_____________________________]     │
│                                     │
│ Email:                              │
│ [_____________________________]     │
│                                     │
│ Sujet:                              │
│ [_____________________________]     │
│                                     │
│ Message:                            │
│ [_____________________________]     │
│ [_____________________________]     │
│ [_____________________________]     │
│                                     │
│ [📤 Envoyer le message]            │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ 📞 Téléphone    📧 Email   📍 Adresse│
│ 01 23 45 67 89  contact@   123 Rue   │
│                 monsite.fr  de la Paix│
└─────────────────────────────────────┘
```

## 🎨 Palette de couleurs

- **Primaire** : Bleu (#0d6efd) - Navigation, boutons principaux
- **Succès** : Vert (#198754) - Inscription, création
- **Avertissement** : Jaune (#ffc107) - Modification, attention
- **Danger** : Rouge (#dc3545) - Suppression, erreurs
- **Info** : Cyan (#0dcaf0) - Informations, contact

## 🔔 Messages Flash

Les messages de succès, d'erreur, d'avertissement et d'information s'affichent en haut de la page avec des alertes Bootstrap colorées et peuvent être fermés par l'utilisateur.

## 📱 Responsive

Le site est entièrement responsive et s'adapte aux mobiles, tablettes et ordinateurs grâce à Bootstrap 5.

## ⚡ Animations

- Survol des cartes : légère élévation avec ombre
- Survol des boutons : légère élévation
- Transitions fluides sur tous les éléments interactifs
