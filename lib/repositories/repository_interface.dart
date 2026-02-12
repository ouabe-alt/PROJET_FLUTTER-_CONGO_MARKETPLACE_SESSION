import '../models/user.dart';
import '../models/product.dart';
import '../models/cart.dart';
import '../models/order.dart';

/// Interface abstraite pour le repository
/// Permet de facilement remplacer l'implémentation locale par une API
abstract class IRepository {
  // Users
  Future<User?> getUserById(String userId);
  Future<User?> getUserByEmail(String email);
  Future<User> createUser(User user);
  Future<User> updateUser(User user);

  // Products
  Future<List<Product>> getProducts({String? category, String? sellerId, String? searchQuery});
  Future<Product?> getProductById(String productId);
  Future<Product> createProduct(Product product);
  Future<Product> updateProduct(Product product);
  Future<void> deleteProduct(String productId);

  // Cart
  Future<Cart?> getCartByBuyerId(String buyerId);
  Future<Cart> saveCart(Cart cart);
  Future<void> deleteCart(String cartId);

  // Orders
  Future<List<Order>> getOrdersByBuyerId(String buyerId);
  Future<Order?> getOrderById(String orderId);
  Future<Order> createOrder(Order order);
  Future<Order> updateOrder(Order order);
}
