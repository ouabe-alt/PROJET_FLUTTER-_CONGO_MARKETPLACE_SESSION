# Résumé de l'Architecture du Marketplace

## 📁 Structure des Fichiers

```
lib/
├── models/              # Modèles de données
│   ├── user.dart
│   ├── product.dart
│   ├── cart.dart
│   ├── cart_item.dart
│   └── order.dart
│
├── repositories/        # Couche d'accès aux données
│   ├── repository_interface.dart
│   └── local_repository.dart
│
├── services/            # Logique métier
│   ├── user_service.dart
│   ├── product_service.dart
│   ├── cart_service.dart
│   └── order_service.dart
│
├── core/                # État global
│   └── app_state.dart
│
└── screens/             # Interface utilisateur
    ├── login_screen.dart
    ├── home_screen.dart
    ├── product_detail_screen.dart
    ├── cart_screen.dart
    ├── categories_screen.dart
    ├── profile_screen.dart
    └── main_navigation.dart
```

## 🔑 Points Clés de l'Architecture

### 1. Séparation des Responsabilités

- **Models** : Structure de données pure
- **Repositories** : Abstraction du stockage (local ou API)
- **Services** : Logique métier et règles de validation
- **Screens** : Interface utilisateur

### 2. Indépendance du Backend

L'interface `IRepository` permet de :
- Utiliser `LocalRepository` (SharedPreferences) en phase bêta
- Remplacer facilement par `APIRepository` en production
- Les services restent inchangés lors de la migration

### 3. Règles Métier Implémentées

✅ Prix figé dans le panier au moment de l'ajout
✅ Commande immuable après création
✅ Validation du stock avant création de commande
✅ Réduction du stock uniquement après validation
✅ Empêche l'achat de son propre produit
✅ Soft delete pour les produits
✅ Gestion des rôles acheteur/vendeur

### 4. Flux de Données

```
UI (Screens)
    ↓
Services (Business Logic)
    ↓
Repository Interface
    ↓
LocalRepository (Bêta) / APIRepository (Production)
```

## 🚀 Utilisation

### Initialisation

```dart
final appState = AppState();

// Se connecter
final user = await appState.login('email@example.com', 'Nom Utilisateur');

// Utiliser les services
final products = await appState.productService.getAllProducts();
final cart = await appState.cartService.getOrCreateCart(user);
```

### Exemple : Ajouter au Panier

```dart
await appState.cartService.addToCart(
  buyer: currentUser,
  product: selectedProduct,
  quantity: 2,
);
```

### Exemple : Créer une Commande

```dart
final order = await appState.orderService.createOrderFromCart(
  buyer: currentUser,
  deliveryAddress: 'Adresse de livraison',
);
```

## 📚 Documentation Complète

Voir `MARKETPLACE_LOGIC.md` pour :
- Détails des entités
- Relations entre entités
- Flux complets
- Erreurs à éviter
- Guide de migration

## 🔄 Migration vers Backend

Pour migrer vers un backend réel :

1. Créer `APIRepository` implémentant `IRepository`
2. Remplacer dans `app_state.dart` :
   ```dart
   repository = APIRepository(baseUrl: 'https://api.example.com');
   ```
3. Les services et l'UI restent inchangés

## ✅ Tests Recommandés

- [ ] Création de produit par vendeur
- [ ] Ajout au panier avec validation
- [ ] Création de commande avec réduction de stock
- [ ] Annulation de commande avec restauration de stock
- [ ] Empêchement d'achat de son propre produit
- [ ] Gestion des rôles acheteur/vendeur

---

*Architecture créée pour le Marketplace Congo - Prête pour développement*
