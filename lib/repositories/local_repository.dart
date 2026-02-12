import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'repository_interface.dart';
import '../models/user.dart';
import '../models/product.dart';
import '../models/cart.dart';
import '../models/order.dart';

/// Implémentation locale du repository pour phase bêta
/// Utilise SharedPreferences pour le stockage
/// Facilement remplaçable par une implémentation API
class LocalRepository implements IRepository {
  static const String _usersKey = 'users';
  static const String _productsKey = 'products';
  static const String _cartsKey = 'carts';
  static const String _ordersKey = 'orders';

  SharedPreferences? _prefs;

  Future<SharedPreferences> get prefs async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  // ========== Users ==========

  @override
  Future<User?> getUserById(String userId) async {
    final users = await _getUsers();
    try {
      return users.firstWhere((user) => user.id == userId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<User?> getUserByEmail(String email) async {
    final users = await _getUsers();
    try {
      return users.firstWhere((user) => user.email == email);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<User> createUser(User user) async {
    final users = await _getUsers();
    users.add(user);
    await _saveUsers(users);
    return user;
  }

  @override
  Future<User> updateUser(User user) async {
    final users = await _getUsers();
    final index = users.indexWhere((u) => u.id == user.id);
    if (index >= 0) {
      users[index] = user;
      await _saveUsers(users);
    }
    return user;
  }

  Future<List<User>> _getUsers() async {
    final p = await prefs;
    final json = p.getString(_usersKey);
    if (json == null) return [];
    final List<dynamic> decoded = jsonDecode(json);
    return decoded.map((map) => User.fromMap(map as Map<String, dynamic>)).toList();
  }

  Future<void> _saveUsers(List<User> users) async {
    final p = await prefs;
    final json = jsonEncode(users.map((u) => u.toMap()).toList());
    await p.setString(_usersKey, json);
  }

  // ========== Products ==========

  @override
  Future<List<Product>> getProducts({String? category, String? sellerId, String? searchQuery}) async {
    var products = await _getProducts();
    
    if (category != null) {
      products = products.where((p) => p.category == category).toList();
    }
    
    if (sellerId != null) {
      products = products.where((p) => p.sellerId == sellerId).toList();
    }
    
    if (searchQuery != null && searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      products = products.where((p) => 
        p.name.toLowerCase().contains(query) || 
        p.description.toLowerCase().contains(query)
      ).toList();
    }
    
    return products.where((p) => p.isActive).toList();
  }

  @override
  Future<Product?> getProductById(String productId) async {
    final products = await _getProducts();
    try {
      return products.firstWhere((p) => p.id == productId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Product> createProduct(Product product) async {
    final products = await _getProducts();
    products.add(product);
    await _saveProducts(products);
    return product;
  }

  @override
  Future<Product> updateProduct(Product product) async {
    final products = await _getProducts();
    final index = products.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      products[index] = product.copyWith(updatedAt: DateTime.now());
      await _saveProducts(products);
    }
    return product;
  }

  @override
  Future<void> deleteProduct(String productId) async {
    final products = await _getProducts();
    products.removeWhere((p) => p.id == productId);
    await _saveProducts(products);
  }

  Future<List<Product>> _getProducts() async {
    final p = await prefs;
    final json = p.getString(_productsKey);
    if (json == null) return [];
    final List<dynamic> decoded = jsonDecode(json);
    return decoded.map((map) => Product.fromMap(map as Map<String, dynamic>)).toList();
  }

  Future<void> _saveProducts(List<Product> products) async {
    final p = await prefs;
    final json = jsonEncode(products.map((p) => p.toMap()).toList());
    await p.setString(_productsKey, json);
  }

  // ========== Cart ==========

  @override
  Future<Cart?> getCartByBuyerId(String buyerId) async {
    final carts = await _getCarts();
    try {
      return carts.firstWhere((c) => c.buyerId == buyerId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Cart> saveCart(Cart cart) async {
    final carts = await _getCarts();
    final index = carts.indexWhere((c) => c.id == cart.id);
    if (index >= 0) {
      carts[index] = cart;
    } else {
      carts.add(cart);
    }
    await _saveCarts(carts);
    return cart;
  }

  @override
  Future<void> deleteCart(String cartId) async {
    final carts = await _getCarts();
    carts.removeWhere((c) => c.id == cartId);
    await _saveCarts(carts);
  }

  Future<List<Cart>> _getCarts() async {
    final p = await prefs;
    final json = p.getString(_cartsKey);
    if (json == null) return [];
    final List<dynamic> decoded = jsonDecode(json);
    return decoded.map((map) => Cart.fromMap(map as Map<String, dynamic>)).toList();
  }

  Future<void> _saveCarts(List<Cart> carts) async {
    final p = await prefs;
    final json = jsonEncode(carts.map((c) => c.toMap()).toList());
    await p.setString(_cartsKey, json);
  }

  // ========== Orders ==========

  @override
  Future<List<Order>> getOrdersByBuyerId(String buyerId) async {
    final orders = await _getOrders();
    return orders.where((o) => o.buyerId == buyerId).toList();
  }

  @override
  Future<Order?> getOrderById(String orderId) async {
    final orders = await _getOrders();
    try {
      return orders.firstWhere((o) => o.id == orderId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Order> createOrder(Order order) async {
    final orders = await _getOrders();
    orders.add(order);
    await _saveOrders(orders);
    return order;
  }

  @override
  Future<Order> updateOrder(Order order) async {
    final orders = await _getOrders();
    final index = orders.indexWhere((o) => o.id == order.id);
    if (index >= 0) {
      orders[index] = order;
      await _saveOrders(orders);
    }
    return order;
  }

  Future<List<Order>> _getOrders() async {
    final p = await prefs;
    final json = p.getString(_ordersKey);
    if (json == null) return [];
    final List<dynamic> decoded = jsonDecode(json);
    return decoded.map((map) => Order.fromMap(map as Map<String, dynamic>)).toList();
  }

  Future<void> _saveOrders(List<Order> orders) async {
    final p = await prefs;
    final json = jsonEncode(orders.map((o) => o.toMap()).toList());
    await p.setString(_ordersKey, json);
  }
}
