class FarmerOrderModel {
  final String orderId;
  final String customerName;
  final String phoneNumber;
  final String address;
  final String productName;
  final String category;
  final int quantity;
  final double totalAmount;
  final String orderDate;

  String status;

  FarmerOrderModel({
    required this.orderId,
    required this.customerName,
    required this.phoneNumber,
    required this.address,
    required this.productName,
    required this.category,
    required this.quantity,
    required this.totalAmount,
    required this.orderDate,
    required this.status,
  });
}