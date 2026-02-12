import 'cart_item.dart';
import 'user.dart';

/// Panier appartenant à un acheteur
/// Temporaire, peut être vidé ou expiré
class Cart {
  final String id;
  final String buyerId; // Référence à l'acheteur
  final List<CartItem> items;
  final DateTime createdAt;
  final DateTime updatedAt;

  Cart({
    required this.id,
    required this.buyerId,
    required this.items,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Vérifie si le panier est vide
  bool get isEmpty => items.isEmpty;

  /// Nombre total d'items dans le panier
  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  /// Prix total du panier
  double get totalPrice {
    return items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  /// Ajouter un item au panier
  Cart addItem(CartItem newItem) {
    // Vérifier si le produit existe déjà dans le panier
    final existingIndex = items.indexWhere((item) => item.productId == newItem.productId);
    
    List<CartItem> updatedItems;
    if (existingIndex >= 0) {
      // Mettre à jour la quantité
      updatedItems = List.from(items);
      final existingItem = items[existingIndex];
      updatedItems[existingIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + newItem.quantity,
      );
    } else {
      // Ajouter un nouvel item
      updatedItems = [...items, newItem];
    }

    return Cart(
      id: id,
      buyerId: buyerId,
      items: updatedItems,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  /// Retirer un item du panier
  Cart removeItem(String itemId) {
    return Cart(
      id: id,
      buyerId: buyerId,
      items: items.where((item) => item.id != itemId).toList(),
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  /// Mettre à jour la quantité d'un item
  Cart updateItemQuantity(String itemId, int newQuantity) {
    if (newQuantity <= 0) {
      return removeItem(itemId);
    }

    return Cart(
      id: id,
      buyerId: buyerId,
      items: items.map((item) {
        if (item.id == itemId) {
          return item.copyWith(quantity: newQuantity);
        }
        return item;
      }).toList(),
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  /// Vider le panier
  Cart clear() {
    return Cart(
      id: id,
      buyerId: buyerId,
      items: [],
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  /// Créer une copie avec des modifications
  Cart copyWith({
    String? id,
    String? buyerId,
    List<CartItem>? items,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Cart(
      id: id ?? this.id,
      buyerId: buyerId ?? this.buyerId,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Conversion vers Map pour stockage local
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'buyerId': buyerId,
      'items': items.map((item) => item.toMap()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Création depuis Map (pour chargement local)
  factory Cart.fromMap(Map<String, dynamic> map) {
    return Cart(
      id: map['id'] as String,
      buyerId: map['buyerId'] as String,
      items: (map['items'] as List)
          .map((item) => CartItem.fromMap(item as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }

  @override
  String toString() {
    return 'Cart(id: $id, buyerId: $buyerId, items: ${items.length}, totalPrice: $totalPrice)';
  }
}
