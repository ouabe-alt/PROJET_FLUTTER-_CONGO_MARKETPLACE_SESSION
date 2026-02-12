import '../models/product.dart';
import '../models/user.dart';
import '../repositories/repository_interface.dart';

/// Service de gestion des produits
/// Contient la logique métier pour les produits avec gestion en mémoire partagée
class ProductService {
  final IRepository repository;

  // Cache en mémoire pour les produits (partagé entre tous les écrans)
  static final List<Product> _sharedProducts = [];
  static bool _demoInitialized = false;

  ProductService(this.repository);

  /// Initialiser les produits de démonstration si nécessaire
  void _initializeDemoProducts() {
    if (!_demoInitialized) {
      _sharedProducts.addAll([
        Product(
          id: '1',
          name: 'Masque Traditionnel',
          description:
              'Masque en bois sculpté à la main par des artisans locaux',
          price: 25000,
          stock: 5,
          imageUrl: 'https://picsum.photos/seed/mask/200/200.jpg',
          sellerId: 'seller1',
          category: 'Artisanat',
          createdAt: DateTime.now().subtract(const Duration(days: 15)),
          updatedAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
        Product(
          id: '2',
          name: 'Huile de Palme',
          description: 'Huile de palme pure et naturelle, produite localement',
          price: 8000,
          stock: 15,
          imageUrl: 'https://picsum.photos/seed/oil/200/200.jpg',
          sellerId: 'seller2',
          category: 'Alimentaire',
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
          updatedAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        Product(
          id: '3',
          name: 'Tissu Wax',
          description: 'Tissu wax de haute qualité, parfait pour vos créations',
          price: 12000,
          stock: 8,
          imageUrl: 'https://picsum.photos/seed/fabric/200/200.jpg',
          sellerId: 'seller1',
          category: 'Textile',
          createdAt: DateTime.now().subtract(const Duration(days: 8)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ]);
      _demoInitialized = true;
    }
  }

  /// Récupérer tous les produits actifs
  Future<List<Product>> getAllProducts({
    String? category,
    String? searchQuery,
  }) async {
    _initializeDemoProducts();

    var products = List<Product>.from(_sharedProducts);

    if (category != null) {
      products = products.where((p) => p.category == category).toList();
    }

    if (searchQuery != null && searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      products = products
          .where(
            (p) =>
                p.name.toLowerCase().contains(query) ||
                p.description.toLowerCase().contains(query) ||
                p.category.toLowerCase().contains(query),
          )
          .toList();
    }

    return products;
  }

  /// Récupérer les produits d'un vendeur
  Future<List<Product>> getProductsBySeller(String sellerId) async {
    _initializeDemoProducts();
    return _sharedProducts.where((p) => p.sellerId == sellerId).toList();
  }

  /// Récupérer un produit par ID
  Future<Product?> getProductById(String productId) async {
    return await repository.getProductById(productId);
  }

  /// Créer un nouveau produit
  /// Vérifie que l'utilisateur est un vendeur
  Future<Product> createProduct({
    required User seller,
    required String name,
    required String description,
    required double price,
    required int stock,
    required String category,
    String? imageUrl,
  }) async {
    if (!seller.canSell) {
      throw Exception('User is not a seller');
    }

    if (price <= 0) {
      throw Exception('Price must be greater than 0');
    }

    if (stock < 0) {
      throw Exception('Stock cannot be negative');
    }

    final product = Product(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      description: description,
      price: price,
      stock: stock,
      sellerId: seller.id,
      category: category,
      imageUrl: imageUrl,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      isActive: true,
    );

    return await repository.createProduct(product);
  }

  /// Mettre à jour un produit
  /// Vérifie que l'utilisateur est le propriétaire
  Future<Product> updateProduct({
    required User user,
    required Product product,
    String? name,
    String? description,
    double? price,
    int? stock,
    String? category,
    String? imageUrl,
    bool? isActive,
  }) async {
    if (product.sellerId != user.id) {
      throw Exception('User is not the owner of this product');
    }

    final updatedProduct = product.copyWith(
      name: name,
      description: description,
      price: price,
      stock: stock,
      category: category,
      imageUrl: imageUrl,
      isActive: isActive,
      updatedAt: DateTime.now(),
    );

    if (updatedProduct.price <= 0) {
      throw Exception('Price must be greater than 0');
    }

    if (updatedProduct.stock < 0) {
      throw Exception('Stock cannot be negative');
    }

    return await repository.updateProduct(updatedProduct);
  }

  /// Supprimer un produit (soft delete)
  Future<void> deleteProduct({
    required User user,
    required String productId,
  }) async {
    final product = await repository.getProductById(productId);
    if (product == null) {
      throw Exception('Product not found');
    }

    if (product.sellerId != user.id) {
      throw Exception('User is not the owner of this product');
    }

    // Soft delete : désactiver au lieu de supprimer
    await repository.updateProduct(
      product.copyWith(isActive: false, updatedAt: DateTime.now()),
    );
  }

  /// Réduire le stock après une commande
  Future<void> reduceStock(String productId, int quantity) async {
    final product = await repository.getProductById(productId);
    if (product == null) {
      throw Exception('Product not found');
    }

    if (product.stock < quantity) {
      throw Exception('Insufficient stock');
    }

    await repository.updateProduct(
      product.copyWith(
        stock: product.stock - quantity,
        updatedAt: DateTime.now(),
      ),
    );
  }
}
