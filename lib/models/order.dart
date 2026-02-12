import 'cart_item.dart';
import 'user.dart';

/// Statut d'une commande
enum OrderStatus {
  pending, // En attente
  confirmed, // Confirmé
  delivered, // Livré
  cancelled, // Annulé
}

/// Commande créée à partir du panier
/// Immuable après validation
class Order {
  final String id;
  final String buyerId; // Référence à l'acheteur
  final List<OrderItem> items; // Copie des items du panier au moment de la commande
  final double totalPrice; // Prix total figé
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? confirmedAt;
  final DateTime? deliveredAt;
  final String? deliveryAddress;
  final String? notes;

  Order({
    required this.id,
    required this.buyerId,
    required this.items,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
    this.confirmedAt,
    this.deliveredAt,
    this.deliveryAddress,
    this.notes,
  });

  /// Vérifie si la commande peut être annulée
  bool get canCancel => status == OrderStatus.pending;

  /// Vérifie si la commande peut être confirmée
  bool get canConfirm => status == OrderStatus.pending;

  /// Vérifie si la commande peut être marquée comme livrée
  bool get canMarkDelivered => status == OrderStatus.confirmed;

  /// Créer une copie avec changement de statut
  Order updateStatus(OrderStatus newStatus) {
    if (status == OrderStatus.delivered || status == OrderStatus.cancelled) {
      throw Exception('Cannot modify a delivered or cancelled order');
    }

    DateTime? confirmedAt = this.confirmedAt;
    DateTime? deliveredAt = this.deliveredAt;

    if (newStatus == OrderStatus.confirmed && status != OrderStatus.confirmed) {
      confirmedAt = DateTime.now();
    } else if (newStatus == OrderStatus.delivered) {
      deliveredAt = DateTime.now();
    }

    return Order(
      id: id,
      buyerId: buyerId,
      items: items,
      totalPrice: totalPrice,
      status: newStatus,
      createdAt: createdAt,
      confirmedAt: confirmedAt,
      deliveredAt: deliveredAt,
      deliveryAddress: deliveryAddress,
      notes: notes,
    );
  }

  /// Conversion vers Map pour stockage local
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'buyerId': buyerId,
      'items': items.map((item) => item.toMap()).toList(),
      'totalPrice': totalPrice,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'confirmedAt': confirmedAt?.toIso8601String(),
      'deliveredAt': deliveredAt?.toIso8601String(),
      'deliveryAddress': deliveryAddress,
      'notes': notes,
    };
  }

  /// Création depuis Map (pour chargement local)
  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'] as String,
      buyerId: map['buyerId'] as String,
      items: (map['items'] as List)
          .map((item) => OrderItem.fromMap(item as Map<String, dynamic>))
          .toList(),
      totalPrice: (map['totalPrice'] as num).toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => OrderStatus.pending,
      ),
      createdAt: DateTime.parse(map['createdAt'] as String),
      confirmedAt: map['confirmedAt'] != null
          ? DateTime.parse(map['confirmedAt'] as String)
          : null,
      deliveredAt: map['deliveredAt'] != null
          ? DateTime.parse(map['deliveredAt'] as String)
          : null,
      deliveryAddress: map['deliveryAddress'] as String?,
      notes: map['notes'] as String?,
    );
  }

  @override
  String toString() {
    return 'Order(id: $id, buyerId: $buyerId, status: $status, totalPrice: $totalPrice)';
  }
}

/// Item dans une commande (copie immuable d'un CartItem)
class OrderItem {
  final String id;
  final String productId;
  final String productName;
  final String? productImageUrl;
  final double unitPrice; // Prix figé
  final int quantity;

  OrderItem({
    required this.id,
    required this.productId,
    required this.productName,
    this.productImageUrl,
    required this.unitPrice,
    required this.quantity,
  });

  /// Prix total pour cet item
  double get totalPrice => unitPrice * quantity;

  /// Créer un OrderItem depuis un CartItem
  factory OrderItem.fromCartItem(CartItem cartItem) {
    return OrderItem(
      id: cartItem.id,
      productId: cartItem.productId,
      productName: cartItem.productName,
      productImageUrl: cartItem.productImageUrl,
      unitPrice: cartItem.unitPrice,
      quantity: cartItem.quantity,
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
    };
  }

  /// Création depuis Map (pour chargement local)
  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      id: map['id'] as String,
      productId: map['productId'] as String,
      productName: map['productName'] as String,
      productImageUrl: map['productImageUrl'] as String?,
      unitPrice: (map['unitPrice'] as num).toDouble(),
      quantity: map['quantity'] as int,
    );
  }
}
