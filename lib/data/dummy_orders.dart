import '../models/order_model.dart';

List<OrderModel> dummyOrders = [

  OrderModel(
    orderId: "NR100001",
    productName: "Country Chicken",
    productImage: "assets/images/chicken.png",
    amount: 1200,
    orderDate: "02 Jul 2026",
    status: "Preparing",
  ),

  OrderModel(
    orderId: "NR100002",
    productName: "Kadaknath Chicken",
    productImage: "assets/images/kadaknath.png",
    amount: 1099,
    orderDate: "30 Jun 2026",
    status: "Out for Delivery",
  ),

  OrderModel(
    orderId: "NR100003",
    productName: "Country Eggs",
    productImage: "assets/images/egg.png",
    amount: 360,
    orderDate: "28 Jun 2026",
    status: "Delivered",
  ),

  OrderModel(
    orderId: "NR100004",
    productName: "Aseel Chicken",
    productImage: "assets/images/aseel_chicken.png",
    amount: 799,
    orderDate: "25 Jun 2026",
    status: "Confirmed",
  ),

  OrderModel(
    orderId: "NR100005",
    productName: "Chicken Meat",
    productImage: "assets/images/chicken_meat.png",
    amount: 650,
    orderDate: "22 Jun 2026",
    status: "Cancelled",
  ),

];