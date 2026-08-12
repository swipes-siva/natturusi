class OrderModel {
  final String orderId;
  final String productName;
  final String productImage;
  final double amount;
  final String orderDate;

  // Not final because farmer can update order status
  String status;

  OrderModel({
    required this.orderId,
    required this.productName,
    required this.productImage,
    required this.amount,
    required this.orderDate,
    required this.status,
  });
}