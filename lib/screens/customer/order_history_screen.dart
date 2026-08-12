import 'package:flutter/material.dart';
import '../../data/dummy_customer_orders.dart';
import '../../models/customer_order_model.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: const Text(
          "📦 My Orders",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: dummyOrders.length,
        itemBuilder: (context, index) {

         CustomerOrderModel order = dummyOrders[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),

            child: Padding(
              padding: const EdgeInsets.all(15),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Row(
                    children: [

                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.green.shade100,
                        child: const Icon(
                          Icons.shopping_basket,
                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Text(
                              order.productName,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              "Order ID : ${order.orderId}",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      Text(
                        "Quantity : ${order.quantity}",
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),

                      Text(
                        "₹${order.totalPrice}",
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      statusChip(order.status),

                      Text(
                        order.orderDate,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                    ],
                  ),

                  const Divider(height: 30),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),

                      onPressed: () {

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          SnackBar(
                            content: Text(
                              "Viewing ${order.orderId}",
                            ),
                          ),
                        );

                      },

                      icon: const Icon(
                        Icons.visibility,
                        color: Colors.white,
                      ),

                      label: const Text(
                        "View Details",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget statusChip(String status) {

    Color color;

    switch (status) {

      case "Delivered":
        color = Colors.green;
        break;

      case "Preparing":
        color = Colors.orange;
        break;

      case "Out for Delivery":
        color = Colors.blue;
        break;

      default:
        color = Colors.grey;
    }

    return Chip(
      backgroundColor: color.withOpacity(0.15),

      label: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}