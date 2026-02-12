import 'product.dart';

/// Item dans le panier
/// Le prix est figé au moment de l'ajout au panier
class CartItem {
  final String id;
  final String productId;
  final String productName; // Copie pour référence même si produit supprimé
  final String? productImageUrl;
  final double unitPrice; // Prix figé au moment de l'ajout
  final int quantity;
  final DateTime addedAt;

  CartItem({
    required this.id,
    required this.productId,
    required this.productName,
    this.productImageUrl,
    required this.unitPrice,
    required this.quantity,
    required this.addedAt,
  });

  /// Prix total pour cet item
  double get totalPrice => unitPrice * quantity;

  /// Créer un CartItem depuis un Product
  factory CartItem.fromProduct(Product product, int quantity) {
    return CartItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      productId: product.id,
      productName: product.name,
      productImageUrl: product.imageUrl,
      unitPrice: product.price, // Prix figé ici
      quantity: quantity,
      addedAt: DateTime.now(),
    );
  }

  /// Créer une copie avec des modifications
  CartItem copyWith({
    String? id,
    String? productId,
    String? productName,
    String? productImageUrl,
    double? unitPrice,
    int? quantity,
    DateTime? addedAt,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImageUrl: productImageUrl ?? this.productImageUrl,
      unitPrice: unitPrice ?? this.unitPrice,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  /// Conversion vers Map pour stockage local
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'productImageUrl': productImageUrl,
      'unitPrice': unitPrice,
      'quantity': quantity,
      'addedAt': addedAt.toIso8601String(),
    };
  }

  /// Création depuis Map (pour chargement local)
  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'] as String,
      productId: map['productId'] as String,
      productName: map['productName'] as String,
      productImageUrl: map['productImageUrl'] as String?,
      unitPrice: (map['unitPrice'] as num).toDouble(),
      quantity: map['quantity'] as int,
      addedAt: DateTime.parse(map['addedAt'] as String),
    );
  }

  @override
  String toString() {
    return 'CartItem(id: $id, productId: $productId, quantity: $quantity, unitPrice: $unitPrice)';
  }
}
