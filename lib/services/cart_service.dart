import '../models/cart.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../models/user.dart';
import '../repositories/repository_interface.dart';
import 'product_service.dart';

/// Service de gestion du panier
/// Gère l'ajout, modification et validation du panier
class CartService {
  final IRepository repository;
  final ProductService productService;

  CartService(this.repository, this.productService);

  /// Récupérer le panier d'un acheteur
  /// Crée un panier vide si aucun n'existe
  Future<Cart> getOrCreateCart(User buyer) async {
    if (!buyer.canBuy) {
      throw Exception('User is not a buyer');
    }

    var cart = await repository.getCartByBuyerId(buyer.id);
    
    if (cart == null) {
      cart = Cart(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        buyerId: buyer.id,
        items: [],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      cart = await repository.saveCart(cart);
    }

    return cart;
  }

  /// Ajouter un produit au panier
  /// Vérifie la disponibilité et fixe le prix
  Future<Cart> addToCart({
    required User buyer,
    required Product product,
    required int quantity,
  }) async {
    if (!buyer.canBuy) {
      throw Exception('User is not a buyer');
    }

    if (!product.isAvailable) {
      throw Exception('Product is not available');
    }

    if (!product.canBuyQuantity(quantity)) {
      throw Exception('Insufficient stock');
    }

    // Vérifier que l'acheteur n'achète pas son propre produit
    if (product.sellerId == buyer.id) {
      throw Exception('Cannot add your own product to cart');
    }

    final cart = await getOrCreateCart(buyer);
    
    // Créer un CartItem avec prix figé
    final cartItem = CartItem.fromProduct(product, quantity);
    
    // Ajouter au panier
    final updatedCart = cart.addItem(cartItem);
    
    return await repository.saveCart(updatedCart);
  }

  /// Retirer un item du panier
  Future<Cart> removeFromCart({
    required User buyer,
    required String itemId,
  }) async {
    final cart = await getOrCreateCart(buyer);
    final updatedCart = cart.removeItem(itemId);
    return await repository.saveCart(updatedCart);
  }

  /// Mettre à jour la quantité d'un item
  Future<Cart> updateItemQuantity({
    required User buyer,
    required String itemId,
    required int newQuantity,
  }) async {
    if (newQuantity <= 0) {
      return removeFromCart(buyer: buyer, itemId: itemId);
    }

    final cart = await getOrCreateCart(buyer);
    final item = cart.items.firstWhere(
      (item) => item.id == itemId,
      orElse: () => throw Exception('Item not found in cart'),
    );

    // Vérifier le stock disponible
    final product = await productService.getProductById(item.productId);
    if (product == null) {
      throw Exception('Product not found');
    }

    if (!product.canBuyQuantity(newQuantity)) {
      throw Exception('Insufficient stock');
    }

    final updatedCart = cart.updateItemQuantity(itemId, newQuantity);
    return await repository.saveCart(updatedCart);
  }

  /// Vider le panier
  Future<Cart> clearCart(User buyer) async {
    final cart = await getOrCreateCart(buyer);
    final clearedCart = cart.clear();
    return await repository.saveCart(clearedCart);
  }

  /// Valider le panier avant création de commande
  /// Vérifie que tous les produits sont encore disponibles
  Future<void> validateCart(Cart cart) async {
    if (cart.isEmpty) {
      throw Exception('Cart is empty');
    }

    for (final item in cart.items) {
      final product = await productService.getProductById(item.productId);
      
      if (product == null) {
        throw Exception('Product ${item.productName} is no longer available');
      }

      if (!product.isAvailable) {
        throw Exception('Product ${item.productName} is not available');
      }

      if (!product.canBuyQuantity(item.quantity)) {
        throw Exception('Insufficient stock for ${item.productName}');
      }
    }
  }
}
