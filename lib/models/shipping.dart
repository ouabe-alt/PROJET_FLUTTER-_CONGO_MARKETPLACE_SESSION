class Shipping {
  final String id;
  final String orderId;
  final String customerName;
  final String productName;
  final String status;
  final String address;
  final DateTime date;

  Shipping({
    required this.id,
    required this.orderId,
    required this.customerName,
    required this.productName,
    required this.status,
    required this.address,
    required this.date,
  });
}
