import 'package:flutter/material.dart';

import '../../widgets/customer/order_summary_card.dart';
import '../../widgets/customer/payment_method_card.dart';
import '../../widgets/customer/place_order_button.dart';
import 'order_success_screen.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        title: const Text("Payment"),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Payment Method",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const PaymentMethodCard(),

            const SizedBox(height: 25),

            const OrderSummaryCard(
              itemsTotal: 1250,
              deliveryCharge: 50,
              discount: 100,
            ),

            const SizedBox(height: 30),

            PlaceOrderButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const OrderSuccessScreen(),
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}