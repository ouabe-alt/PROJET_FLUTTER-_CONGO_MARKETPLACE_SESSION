import '../models/product.dart';
import '../models/user.dart';
import '../repositories/repository_interface.dart';
import '../repositories/local_repository.dart';
import '../services/user_service.dart';
import '../services/product_service.dart';
import '../services/cart_service.dart';
import '../services/order_service.dart';

/// État global de l'application
/// Centralise l'accès aux services et au repository
class AppState {
  // Repository (peut être remplacé par APIRepository en production)
  late final IRepository repository;

  // Services
  late final UserService userService;
  late final ProductService productService;
  late final CartService cartService;
  late final OrderService orderService;

  // Utilisateur actuel
  User? currentUser;

  // Produits de démonstration
  List<Product> _products = [];

  // Utilisateurs de démonstration
  List<User> _users = [];

  AppState({User? user}) {
    // Initialiser le repository (LocalRepository pour bêta)
    repository = LocalRepository();

    // Initialiser les services
    productService = ProductService(repository);
    cartService = CartService(repository, productService);
    orderService = OrderService(repository, cartService, productService);
    userService = UserService(repository);

    currentUser = user;
    _initializeData();
  }

  void _initializeData() {
    // Ajouter des produits de démonstration
    _products = [
      Product(
        id: '1',
        name: 'Produit Artisanal 1',
        description: 'Produit artisanal local de grande qualité',
        price: 15000,
        imageUrl:
            'https://images.unsplash.com/photo-1543166176-7b5c4dd4e4?w=800',
        stock: 5,
        sellerId: 'seller_1',
        category: 'Artisanat',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Product(
        id: '2',
        name: 'Produit Local 2',
        description: 'Produit local traditionnel',
        price: 25000,
        imageUrl: 'https://images.unsplash.com/photo-1574944968005-8d9d0?w=800',
        stock: 3,
        sellerId: 'seller_1',
        category: 'Local',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      Product(
        id: '3',
        name: 'Service Premium',
        description: 'Service professionnel de haute qualité',
        price: 50000,
        imageUrl:
            'https://images.unsplash.com/photo-1566666584-9b5c4dd4e4?w=800',
        stock: 10,
        sellerId: 'seller_2',
        category: 'Service',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];

    // Ajouter des utilisateurs de démonstration
    _users = [
      User(
        id: 'user_1',
        name: 'Jean Dupont',
        email: 'jean@example.com',
        isBuyer: true,
        isSeller: false,
        createdAt: DateTime.now(),
      ),
      User(
        id: 'seller_1',
        name: 'Marie Mbala',
        email: 'marie@example.com',
        isBuyer: false,
        isSeller: true,
        createdAt: DateTime.now(),
      ),
      User(
        id: 'seller_2',
        name: 'Pierre Kanza',
        email: 'pierre@example.com',
        isBuyer: false,
        isSeller: true,
        createdAt: DateTime.now(),
      ),
    ];
  }

  /// Se connecter (utilise le repository local)
  Future<User> login(String email, String name) async {
    var user = await userService.getUserByEmail(email);

    if (user == null) {
      // Créer un nouvel utilisateur (acheteur par défaut)
      user = await userService.createUser(
        email: email,
        name: name,
        isBuyer: true,
        isSeller: false,
      );
    }

    currentUser = user;
    return user;
  }

  /// S'inscrire (utilise le repository local)
  Future<User> signUp(
    String email,
    String name,
    bool isBuyer,
    bool isSeller,
  ) async {
    // Vérifier si l'utilisateur existe déjà
    var existingUser = await userService.getUserByEmail(email);
    if (existingUser != null) {
      throw Exception('Un utilisateur avec cet email existe déjà');
    }

    // Créer le nouvel utilisateur
    final user = await userService.createUser(
      email: email,
      name: name,
      isBuyer: isBuyer,
      isSeller: isSeller,
    );

    currentUser = user;
    return user;
  }

  /// Déconnexion
  void logout() {
    currentUser = null;
  }

  /// Vérifier si l'utilisateur est connecté
  bool get isLoggedIn => currentUser != null;

  List<Product> getProducts() {
    return _products;
  }

  List<Product> getProductsBySeller(String sellerId) {
    return _products.where((product) => product.sellerId == sellerId).toList();
  }

  List<Product> getAllProducts() {
    return _products;
  }

  void addProduct(Product product) {
    _products.add(product);
  }

  void updateProduct(Product product) {
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
    }
  }

  void deleteProduct(String productId) {
    _products.removeWhere((product) => product.id == productId);
  }

  List<User> getUsers() {
    return _users;
  }

  User? getUserById(String userId) {
    try {
      return _users.firstWhere((user) => user.id == userId);
    } catch (e) {
      return null;
    }
  }
}
