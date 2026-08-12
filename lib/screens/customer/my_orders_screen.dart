import 'package:flutter/material.dart';

import '../../data/dummy_orders.dart';
import '../../widgets/customer/order_card.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("My Orders"),
      ),

      body: dummyOrders.isEmpty
          ? const Center(
              child: Text(
                "No Orders Found",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: dummyOrders.length,
              itemBuilder: (context, index) {
                return OrderCard(
                  order: dummyOrders[index],
                );
              },
            ),
    );
  }
}