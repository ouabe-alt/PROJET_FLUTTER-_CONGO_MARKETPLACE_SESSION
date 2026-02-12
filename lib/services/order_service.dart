import '../models/order.dart';
import '../models/user.dart';
import '../repositories/repository_interface.dart';
import 'cart_service.dart';
import 'product_service.dart';

/// Service de gestion des commandes
/// Gère la création et le suivi des commandes
class OrderService {
  final IRepository repository;
  final CartService cartService;
  final ProductService productService;

  OrderService(this.repository, this.cartService, this.productService);

  /// Créer une commande à partir du panier
  /// Valide le panier, crée la commande immuable, vide le panier
  Future<Order> createOrderFromCart({
    required User buyer,
    String? deliveryAddress,
    String? notes,
  }) async {
    if (!buyer.canBuy) {
      throw Exception('User is not a buyer');
    }

    // Récupérer le panier
    final cart = await cartService.getOrCreateCart(buyer);

    // Valider le panier
    await cartService.validateCart(cart);

    // Créer la commande avec copie immuable des items
    final orderItems = cart.items
        .map((item) => OrderItem.fromCartItem(item))
        .toList();

    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      buyerId: buyer.id,
      items: orderItems,
      totalPrice: cart.totalPrice,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      deliveryAddress: deliveryAddress ?? buyer.address,
      notes: notes,
    );

    // Sauvegarder la commande
    final savedOrder = await repository.createOrder(order);

    // Réduire le stock pour chaque produit
    for (final item in cart.items) {
      await productService.reduceStock(item.productId, item.quantity);
    }

    // Vider le panier
    await cartService.clearCart(buyer);

    return savedOrder;
  }

  /// Récupérer les commandes d'un acheteur
  Future<List<Order>> getOrdersByBuyer(User buyer) async {
    return await repository.getOrdersByBuyerId(buyer.id);
  }

  /// Récupérer une commande par ID
  Future<Order?> getOrderById(String orderId) async {
    return await repository.getOrderById(orderId);
  }

  /// Confirmer une commande
  Future<Order> confirmOrder({
    required User user,
    required String orderId,
  }) async {
    final order = await repository.getOrderById(orderId);
    if (order == null) {
      throw Exception('Order not found');
    }

    if (order.buyerId != user.id) {
      throw Exception('User is not the owner of this order');
    }

    if (!order.canConfirm) {
      throw Exception('Order cannot be confirmed');
    }

    final updatedOrder = order.updateStatus(OrderStatus.confirmed);
    return await repository.updateOrder(updatedOrder);
  }

  /// Marquer une commande comme livrée
  Future<Order> markAsDelivered({
    required User user,
    required String orderId,
  }) async {
    final order = await repository.getOrderById(orderId);
    if (order == null) {
      throw Exception('Order not found');
    }

    if (order.buyerId != user.id) {
      throw Exception('User is not the owner of this order');
    }

    if (!order.canMarkDelivered) {
      throw Exception('Order cannot be marked as delivered');
    }

    final updatedOrder = order.updateStatus(OrderStatus.delivered);
    return await repository.updateOrder(updatedOrder);
  }

  /// Annuler une commande
  Future<Order> cancelOrder({
    required User user,
    required String orderId,
  }) async {
    final order = await repository.getOrderById(orderId);
    if (order == null) {
      throw Exception('Order not found');
    }

    if (order.buyerId != user.id) {
      throw Exception('User is not the owner of this order');
    }

    if (!order.canCancel) {
      throw Exception('Order cannot be cancelled');
    }

    // Restaurer le stock
    for (final item in order.items) {
      final product = await productService.getProductById(item.productId);
      if (product != null) {
        await productService.updateProduct(
          user: user,
          product: product,
          stock: product.stock + item.quantity,
        );
      }
    }

    final updatedOrder = order.updateStatus(OrderStatus.cancelled);
    return await repository.updateOrder(updatedOrder);
  }
}
