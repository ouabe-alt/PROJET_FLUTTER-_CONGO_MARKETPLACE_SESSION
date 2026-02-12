import 'user.dart';

/// Modèle produit créé par un vendeur
/// Visible par tous les utilisateurs
class Product {
  final String id;
  final String name;
  final String description;
  final double price; // Prix en FCFA
  final int stock; // Quantité disponible
  final String sellerId; // Référence au vendeur
  final String category;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive; // Pour désactiver sans supprimer

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.sellerId,
    required this.category,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    this.isActive = true,
  });

  /// Vérifie si le produit est disponible
  bool get isAvailable => isActive && stock > 0;

  /// Vérifie si le produit peut être acheté en quantité donnée
  bool canBuyQuantity(int quantity) {
    return isAvailable && stock >= quantity;
  }

  /// Créer une copie avec des modifications
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    int? stock,
    String? sellerId,
    String? category,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      sellerId: sellerId ?? this.sellerId,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  /// Conversion vers Map pour stockage local
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'sellerId': sellerId,
      'category': category,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  /// Création depuis Map (pour chargement local)
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      stock: map['stock'] as int,
      sellerId: map['sellerId'] as String,
      category: map['category'] as String,
      imageUrl: map['imageUrl'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
      isActive: map['isActive'] as bool? ?? true,
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, stock: $stock, sellerId: $sellerId)';
  }
}
