import '../models/customer_order_model.dart';

List<CustomerOrderModel> dummyOrders = [

  CustomerOrderModel(
    orderId: "ORD1001",
    productName: "Aseel Chicken",
    quantity: 2,
    totalPrice: 2400,
    status: "Delivered",
    orderDate: "25 Jun 2026",
  ),

  CustomerOrderModel(
    orderId: "ORD1002",
    productName: "Country Eggs",
    quantity: 30,
    totalPrice: 450,
    status: "Preparing",
    orderDate: "27 Jun 2026",
  ),

  CustomerOrderModel(
    orderId: "ORD1003",
    productName: "Kadaknath Chicken",
    quantity: 1,
    totalPrice: 1500,
    status: "Out for Delivery",
    orderDate: "29 Jun 2026",
  ),

];