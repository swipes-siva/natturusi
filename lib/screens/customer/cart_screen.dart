import 'package:flutter/material.dart';

import '../../data/dummy_products.dart';
import '../../models/product_model.dart';
import 'address_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<ProductModel> cartItems = [
    products[0],
    products[3],
  ];

  final Map<String, int> quantities = {
    "P001": 1,
    "P004": 2,
  };

  @override
  Widget build(BuildContext context) {
    double subtotal = 0;

    for (var item in cartItems) {
      subtotal += item.discountPrice * (quantities[item.id] ?? 1);
    }

    const deliveryCharge = 50.0;
    const discount = 30.0;

    final total = subtotal + deliveryCharge - discount;

    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        title: const Text("My Cart"),
        centerTitle: true,
      ),

      body: Column(
        children: [
                    Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: cartItems.length,

              itemBuilder: (context, index) {
                final product = cartItems[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 15),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(12),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        /// Product Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),

                          child: Image.asset(
                            product.image,
                            width: 90,
                            height: 90,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 15),

                        /// Product Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [

                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                product.unit,
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                "₹${product.discountPrice.toStringAsFixed(0)}",
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),

                              /// Quantity Buttons
                              Row(
                                children: [

                                  IconButton(
                                    onPressed: () {
                                      if ((quantities[product.id] ?? 1) > 1) {
                                        setState(() {
                                          quantities[product.id] =
                                              (quantities[product.id] ?? 1) - 1;
                                        });
                                      }
                                    },

                                    icon: const Icon(
                                      Icons.remove_circle,
                                      color: Colors.red,
                                    ),
                                  ),

                                  Text(
                                    "${quantities[product.id]}",
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        quantities[product.id] =
                                            (quantities[product.id] ?? 1) + 1;
                                      });
                                    },

                                    icon: const Icon(
                                      Icons.add_circle,
                                      color: Colors.green,
                                    ),
                                  ),

                                  const Spacer(),

                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        cartItems.removeAt(index);
                                        quantities.remove(product.id);
                                      });
                                    },

                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                  ),

                                ],
                              ),

                            ],
                          ),
                        ),

                      ],
                    ),
                  ),
                );
              },
            ),
          ),
                    /// Price Summary
          Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Subtotal",
                      style: TextStyle(fontSize: 16),
                    ),
                    Text(
                      "₹${subtotal.toStringAsFixed(0)}",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Delivery Charge",
                      style: TextStyle(fontSize: 16),
                    ),
                    Text(
                      "₹50",
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Discount",
                      style: TextStyle(fontSize: 16),
                    ),
                    Text(
                      "- ₹30",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),

                const Divider(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "₹${total.toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    onPressed: () {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const AddressScreen(),
        ),
      );

    },
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
    child: const Text(
      "Proceed to Checkout",
      style: TextStyle(
        fontSize: 18,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),
              ],
            ),
          ),
                  ],
      ),
    );
  }
}