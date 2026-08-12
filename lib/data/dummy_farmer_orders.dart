import '../models/farmer_order_model.dart';

List<FarmerOrderModel> dummyFarmerOrders = [

  FarmerOrderModel(
    orderId: "NR100001",
    customerName: "Siva",
    phoneNumber: "9876543210",
    address: "Chennai",
    productName: "Country Chicken",
    category: "Live Chicken",
    quantity: 2,
    totalAmount: 1200,
    orderDate: "02 Jul 2026",
    status: "Pending",
  ),

  FarmerOrderModel(
    orderId: "NR100002",
    customerName: "Rahul",
    phoneNumber: "9876543211",
    address: "Coimbatore",
    productName: "Kadaknath Chicken",
    category: "Live Chicken",
    quantity: 1,
    totalAmount: 1099,
    orderDate: "03 Jul 2026",
    status: "Accepted",
  ),

  FarmerOrderModel(
    orderId: "NR100003",
    customerName: "Arun",
    phoneNumber: "9876543212",
    address: "Madurai",
    productName: "Country Eggs",
    category: "Eggs",
    quantity: 30,
    totalAmount: 360,
    orderDate: "04 Jul 2026",
    status: "Preparing",
  ),

  FarmerOrderModel(
    orderId: "NR100004",
    customerName: "Kumar",
    phoneNumber: "9876543213",
    address: "Salem",
    productName: "Chicken Meat",
    category: "Meat",
    quantity: 3,
    totalAmount: 900,
    orderDate: "05 Jul 2026",
    status: "Out for Delivery",
  ),

  FarmerOrderModel(
    orderId: "NR100005",
    customerName: "Vijay",
    phoneNumber: "9876543214",
    address: "Erode",
    productName: "Aseel Chicken",
    category: "Live Chicken",
    quantity: 1,
    totalAmount: 1500,
    orderDate: "06 Jul 2026",
    status: "Delivered",
  ),

];