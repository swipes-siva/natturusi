class CustomerOrderModel {
  final String orderId;
  final String productName;
  final int quantity;
  final double totalPrice;
  final String status;
  final String orderDate;

  CustomerOrderModel({
    required this.orderId,
    required this.productName,
    required this.quantity,
    required this.totalPrice,
    required this.status,
    required this.orderDate,
  });
}