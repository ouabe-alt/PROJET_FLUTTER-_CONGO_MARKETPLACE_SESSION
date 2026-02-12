# Logique Complète du Marketplace Congo

## 📋 Table des matières

1. [Architecture Générale](#architecture-générale)
2. [Entités Principales](#entités-principales)
3. [Relations entre Entités](#relations-entre-entités)
4. [Flux Complets](#flux-complets)
5. [Erreurs à Éviter](#erreurs-à-éviter)
6. [Architecture Technique](#architecture-technique)

---

## 🏗️ Architecture Générale

Le marketplace est conçu avec une architecture en couches :

```
┌─────────────────────────────────────┐
│         UI Layer (Screens)          │
└─────────────────────────────────────┘
                  ↓
┌─────────────────────────────────────┐
│      Services (Business Logic)      │
│  - ProductService                   │
│  - CartService                      │
│  - OrderService                     │
│  - UserService                      │
└─────────────────────────────────────┘
                  ↓
┌─────────────────────────────────────┐
│    Repository Interface (Abstract)   │
└─────────────────────────────────────┘
                  ↓
┌─────────────────────────────────────┐
│   LocalRepository (Phase Bêta)      │
│   API Repository (Production)        │
└─────────────────────────────────────┘
```

---

## 📦 Entités Principales

### 1. User (Utilisateur)

**Propriétés :**
- `id` : Identifiant unique
- `email` : Email (unique)
- `name` : Nom complet
- `phone` : Téléphone (optionnel)
- `address` : Adresse (optionnel)
- `isBuyer` : Peut acheter
- `isSeller` : Peut vendre
- `createdAt` : Date de création
- `profileImageUrl` : Photo de profil (optionnel)

**Règles métier :**
- Un utilisateur peut être à la fois acheteur ET vendeur
- Les rôles sont indépendants et peuvent être activés/désactivés
- Un utilisateur ne peut pas acheter ses propres produits

### 2. Product (Produit)

**Propriétés :**
- `id` : Identifiant unique
- `name` : Nom du produit
- `description` : Description détaillée
- `price` : Prix en FCFA
- `stock` : Quantité disponible
- `sellerId` : Référence au vendeur (User.id)
- `category` : Catégorie du produit
- `imageUrl` : URL de l'image (optionnel)
- `createdAt` : Date de création
- `updatedAt` : Date de dernière modification
- `isActive` : Produit actif (soft delete)

**Règles métier :**
- Un produit appartient à un seul vendeur
- Le stock ne peut pas être négatif
- Le prix doit être strictement positif
- Un produit peut être désactivé sans être supprimé (soft delete)
- Visible par tous les utilisateurs (acheteurs et vendeurs)

### 3. Cart (Panier)

**Propriétés :**
- `id` : Identifiant unique
- `buyerId` : Référence à l'acheteur (User.id)
- `items` : Liste de CartItem
- `createdAt` : Date de création
- `updatedAt` : Date de dernière modification

**Règles métier :**
- Un panier appartient à un seul acheteur
- Un acheteur a un seul panier actif
- Le panier est temporaire (peut être vidé ou expiré)
- Les items peuvent être ajoutés, modifiés ou retirés
- Le prix des items est figé au moment de l'ajout

### 4. CartItem (Item du Panier)

**Propriétés :**
- `id` : Identifiant unique
- `productId` : Référence au produit
- `productName` : Nom du produit (copie)
- `productImageUrl` : Image (copie)
- `unitPrice` : Prix unitaire figé
- `quantity` : Quantité
- `addedAt` : Date d'ajout

**Règles métier :**
- Le prix est figé au moment de l'ajout (même si le produit change de prix)
- Si le même produit est ajouté plusieurs fois, les quantités sont additionnées
- Contient une copie du nom et de l'image pour référence même si le produit est supprimé

### 5. Order (Commande)

**Propriétés :**
- `id` : Identifiant unique
- `buyerId` : Référence à l'acheteur
- `items` : Liste de OrderItem (copie immuable)
- `totalPrice` : Prix total figé
- `status` : Statut (pending, confirmed, delivered, cancelled)
- `createdAt` : Date de création
- `confirmedAt` : Date de confirmation (optionnel)
- `deliveredAt` : Date de livraison (optionnel)
- `deliveryAddress` : Adresse de livraison
- `notes` : Notes (optionnel)

**Règles métier :**
- Une commande est immuable après création (sauf changement de statut)
- Les items sont une copie des CartItem au moment de la commande
- Le prix total est figé
- Les statuts suivent un flux : pending → confirmed → delivered
- Une commande peut être annulée uniquement si elle est en "pending"

### 6. OrderItem (Item de Commande)

**Propriétés :**
- `id` : Identifiant unique
- `productId` : Référence au produit
- `productName` : Nom du produit (copie)
- `productImageUrl` : Image (copie)
- `unitPrice` : Prix unitaire figé
- `quantity` : Quantité

**Règles métier :**
- Copie immuable d'un CartItem
- Ne peut pas être modifié après création de la commande

---

## 🔗 Relations entre Entités

```
User (Vendeur)
    ↓ (1:N)
Product
    ↓ (N:1)
CartItem (dans Cart)
    ↓ (N:1)
Cart (appartient à User Acheteur)
    ↓ (1:1)
Order (créée depuis Cart)
    ↓ (1:N)
OrderItem (copie immuable de CartItem)
```

### Diagramme de Relations

```
┌─────────┐
│  User   │
└────┬────┘
     │
     ├───(1:N)───┐
     │            │
     │      ┌──────────┐
     │      │ Product  │
     │      └────┬─────┘
     │           │
     │           │ (référence)
     │           │
     │      ┌────▼─────────┐
     │      │  CartItem   │
     │      └────┬────────┘
     │           │
     │           │ (contenu dans)
     │           │
     │      ┌────▼────┐
     │      │  Cart   │
     │      └────┬────┘
     │           │
     │           │ (génère)
     │           │
     │      ┌────▼────┐
     │      │  Order  │
     │      └────┬────┘
     │           │
     │           │ (contient)
     │           │
     │      ┌────▼─────────┐
     │      │ OrderItem   │
     │      └──────────────┘
     │
     └───(1:N)───┐
                 │
           ┌─────▼─────┐
           │   Cart   │
           └──────────┘
```

---

## 🔄 Flux Complets

### Flux 1 : Création d'un Produit par un Vendeur

```
1. User (isSeller = true) se connecte
2. UserService vérifie le rôle vendeur
3. ProductService.createProduct() :
   - Vérifie que user.canSell
   - Vérifie que price > 0
   - Vérifie que stock >= 0
   - Crée le Product avec sellerId = user.id
   - Sauvegarde via Repository
4. Le produit est visible par tous les utilisateurs
```

**Erreurs possibles :**
- ❌ User n'est pas vendeur
- ❌ Prix négatif ou nul
- ❌ Stock négatif

### Flux 2 : Ajout d'un Produit au Panier

```
1. Acheteur parcourt les produits
2. Acheteur sélectionne un produit et une quantité
3. CartService.addToCart() :
   - Vérifie que user.canBuy
   - Vérifie que product.isAvailable
   - Vérifie que product.canBuyQuantity(quantity)
   - Vérifie que product.sellerId != buyer.id (ne peut pas acheter son propre produit)
   - Crée un CartItem avec prix figé (product.price)
   - Récupère ou crée le Cart de l'acheteur
   - Ajoute le CartItem au Cart
   - Si le produit existe déjà, additionne les quantités
   - Sauvegarde le Cart
4. Le panier est mis à jour
```

**Erreurs possibles :**
- ❌ User n'est pas acheteur
- ❌ Produit non disponible
- ❌ Stock insuffisant
- ❌ Tentative d'acheter son propre produit

### Flux 3 : Validation d'une Commande

```
1. Acheteur consulte son panier
2. Acheteur clique sur "Passer commande"
3. OrderService.createOrderFromCart() :
   a. Récupère le Cart de l'acheteur
   b. CartService.validateCart() :
      - Vérifie que le panier n'est pas vide
      - Pour chaque CartItem :
        * Vérifie que le produit existe encore
        * Vérifie que le produit est disponible
        * Vérifie que le stock est suffisant
   c. Si validation OK :
      * Crée des OrderItem (copie immuable des CartItem)
      * Crée l'Order avec status = pending
      * Sauvegarde l'Order
      * Pour chaque item :
        * ProductService.reduceStock() : réduit le stock
      * CartService.clearCart() : vide le panier
4. La commande est créée et le panier est vidé
```

**Erreurs possibles :**
- ❌ Panier vide
- ❌ Produit supprimé entre-temps
- ❌ Produit devenu indisponible
- ❌ Stock insuffisant

### Flux 4 : Suivi d'une Commande

```
1. Acheteur consulte ses commandes
2. OrderService.getOrdersByBuyer() récupère les commandes
3. Changement de statut :
   a. pending → confirmed :
      * OrderService.confirmOrder()
      * Vérifie que order.canConfirm
      * Met à jour order.status = confirmed
      * Met à jour order.confirmedAt
   
   b. confirmed → delivered :
      * OrderService.markAsDelivered()
      * Vérifie que order.canMarkDelivered
      * Met à jour order.status = delivered
      * Met à jour order.deliveredAt
   
   c. pending → cancelled :
      * OrderService.cancelOrder()
      * Vérifie que order.canCancel
      * Restaure le stock pour chaque item
      * Met à jour order.status = cancelled
```

**Erreurs possibles :**
- ❌ Tentative de modifier une commande livrée/annulée
- ❌ Tentative de confirmer une commande déjà confirmée
- ❌ Tentative de marquer comme livré une commande non confirmée

---

## ⚠️ Erreurs à Éviter

### 1. Modification d'une Commande après Validation

**❌ ERREUR :**
```dart
// Ne JAMAIS faire ça
order.items[0].quantity = 5; // Modifier un OrderItem
order.totalPrice = 1000; // Modifier le prix total
```

**✅ SOLUTION :**
- Les OrderItem sont immuables après création
- Utiliser `updateStatus()` uniquement pour changer le statut
- Créer une nouvelle commande si besoin de modifications

### 2. Mélange Panier/Produit

**❌ ERREUR :**
```dart
// Ne JAMAIS faire ça
cart.items[0].unitPrice = product.price; // Mettre à jour le prix dans le panier
```

**✅ SOLUTION :**
- Le prix dans CartItem est figé au moment de l'ajout
- Si le prix du produit change, le panier garde l'ancien prix
- La validation de commande vérifie la disponibilité, pas le prix

### 3. Modification du Stock sans Validation

**❌ ERREUR :**
```dart
// Ne JAMAIS faire ça
product.stock -= quantity; // Réduire le stock avant validation
```

**✅ SOLUTION :**
- Réduire le stock uniquement après validation de la commande
- Utiliser `ProductService.reduceStock()` dans `OrderService`

### 4. Permettre l'Achat de son Propre Produit

**❌ ERREUR :**
```dart
// Ne JAMAIS faire ça
if (product.sellerId == buyer.id) {
  // Permettre quand même l'ajout
}
```

**✅ SOLUTION :**
- Vérifier dans `CartService.addToCart()` que `product.sellerId != buyer.id`
- Lever une exception si tentative d'achat de son propre produit

### 5. Permettre la Modification d'une Commande Livrée

**❌ ERREUR :**
```dart
// Ne JAMAIS faire ça
if (order.status == OrderStatus.delivered) {
  order.status = OrderStatus.pending; // Réouvrir une commande livrée
}
```

**✅ SOLUTION :**
- Vérifier `order.canCancel`, `order.canConfirm`, `order.canMarkDelivered`
- Bloquer toute modification si `status == delivered || status == cancelled`

### 6. Ne pas Vérifier le Stock avant Validation

**❌ ERREUR :**
```dart
// Ne JAMAIS faire ça
final order = createOrder(cart); // Sans valider le stock
```

**✅ SOLUTION :**
- Toujours appeler `CartService.validateCart()` avant création
- Vérifier chaque item individuellement

### 7. Stock Négatif

**❌ ERREUR :**
```dart
// Ne JAMAIS faire ça
product.stock = -5; // Stock négatif
```

**✅ SOLUTION :**
- Vérifier dans `ProductService` que `stock >= 0`
- Lever une exception si stock négatif

---

## 🏛️ Architecture Technique

### Repository Pattern

L'interface `IRepository` permet de facilement remplacer l'implémentation :

```dart
// Phase Bêta : LocalRepository (SharedPreferences)
final repository = LocalRepository();

// Production : APIRepository (HTTP calls)
final repository = APIRepository(baseUrl: 'https://api.marchecongo.com');
```

### Services

Chaque service gère une partie de la logique métier :

- **UserService** : Gestion des utilisateurs et rôles
- **ProductService** : Gestion des produits et stock
- **CartService** : Gestion du panier et validation
- **OrderService** : Gestion des commandes et statuts

### Flux de Données

```
UI → Service → Repository → Storage
                ↓
            (Interface)
                ↓
        LocalRepository (Bêta)
        APIRepository (Production)
```

### Migration vers Backend

Pour migrer vers un backend réel :

1. Créer `APIRepository` implémentant `IRepository`
2. Remplacer `LocalRepository` par `APIRepository`
3. Les services restent inchangés
4. L'UI reste inchangée

**Exemple :**

```dart
// Avant (Bêta)
final repository = LocalRepository();

// Après (Production)
final repository = APIRepository(
  baseUrl: 'https://api.marchecongo.com',
  apiKey: 'your-api-key',
);
```

---

## 📝 Résumé des Règles Métier

1. ✅ Un utilisateur peut être acheteur ET vendeur
2. ✅ Un utilisateur ne peut pas acheter ses propres produits
3. ✅ Le prix dans le panier est figé au moment de l'ajout
4. ✅ Une commande est immuable après création (sauf statut)
5. ✅ Le stock est réduit uniquement après validation de commande
6. ✅ Une commande ne peut être annulée qu'en statut "pending"
7. ✅ Le panier est validé avant création de commande
8. ✅ Les produits peuvent être désactivés (soft delete)
9. ✅ Les OrderItem sont une copie immuable des CartItem

---

## 🚀 Prochaines Étapes

1. **Phase Bêta** : Utiliser `LocalRepository` avec SharedPreferences
2. **Tests** : Tester tous les flux et cas d'erreur
3. **Migration** : Créer `APIRepository` pour production
4. **Sécurité** : Ajouter authentification et autorisation
5. **Notifications** : Ajouter notifications pour changements de statut

---

*Documentation créée pour le Marketplace Congo - Version 1.0*
