import 'package:flutter/material.dart';

class OrderSummaryCard extends StatelessWidget {
  final double itemsTotal;
  final double deliveryCharge;
  final double discount;

  const OrderSummaryCard({
    super.key,
    required this.itemsTotal,
    required this.deliveryCharge,
    required this.discount,
  });

  @override
  Widget build(BuildContext context) {
    final double total =
        itemsTotal + deliveryCharge - discount;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            const Text(
              "Order Summary",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            buildRow(
              "Items Total",
              "₹${itemsTotal.toStringAsFixed(0)}",
            ),

            const SizedBox(height: 12),

            buildRow(
              "Delivery Charge",
              "₹${deliveryCharge.toStringAsFixed(0)}",
            ),

            const SizedBox(height: 12),

            buildRow(
              "Discount",
              "- ₹${discount.toStringAsFixed(0)}",
              valueColor: Colors.green,
            ),

            const Divider(height: 30),

            buildRow(
              "Total",
              "₹${total.toStringAsFixed(0)}",
              isBold: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRow(
    String title,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [

        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight:
                isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),

        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            color: valueColor,
            fontWeight:
                isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}