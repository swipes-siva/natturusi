import 'package:flutter/material.dart';

import '../../models/product_model.dart';
import 'package:nattu_rusi/screens/customer/cart_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState
    extends State<ProductDetailsScreen> {

  int quantity = 1;

  String selectedWeight = "1 Kg";

  @override
  Widget build(BuildContext context) {

    final product = widget.product;

    return Scaffold(

      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(

        title: const Text("Product Details"),

        backgroundColor: Colors.green,

        foregroundColor: Colors.white,

        actions: [

          IconButton(
            onPressed: () {},

            icon: const Icon(Icons.favorite_border),
          ),

        ],
      ),

      body: SingleChildScrollView(

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Hero(
              tag: product.id,

              child: Image.asset(
                product.image,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [

                      const Icon(
                        Icons.star,
                        color: Colors.orange,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        product.rating.toString(),
                      ),

                      const Spacer(),

                      Text(
                        "₹${product.discountPrice.toStringAsFixed(0)}",
                        style: const TextStyle(
                          fontSize: 26,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Text(
                        "₹${product.price.toStringAsFixed(0)}",
                        style: const TextStyle(
                          decoration:
                              TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 20),
                                    /// Description
                  const Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    product.description,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 25),

                  /// Weight Selection
                  const Text(
                    "Select Weight",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 10,
                    children: [
                      buildWeightChip("500 g"),
                      buildWeightChip("1 Kg"),
                      buildWeightChip("2 Kg"),
                    ],
                  ),

                  const SizedBox(height: 25),

                  /// Quantity
                  const Text(
                    "Quantity",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (quantity > 1) {
                            setState(() {
                              quantity--;
                            });
                          }
                        },
                        icon: const Icon(Icons.remove_circle),
                        color: Colors.red,
                        iconSize: 35,
                      ),

                      Text(
                        quantity.toString(),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },
                        icon: const Icon(Icons.add_circle),
                        color: Colors.green,
                        iconSize: 35,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  /// Delivery Card
                  Container(
                    padding: const EdgeInsets.all(15),

                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: const Row(
                      children: [
                        Icon(
                          Icons.local_shipping,
                          color: Colors.green,
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            "Delivery within 30 Minutes",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                                    /// Add To Cart Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                     onPressed: () {

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: Colors.green,
      duration: const Duration(seconds: 2),
      content: Text(
        "${product.name} added to cart",
      ),
      action: SnackBarAction(
        label: "VIEW CART",
        textColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CartScreen(),
            ),
          );
        },
      ),
    ),
  );

},
                      icon: const Icon(
                        Icons.shopping_cart,
                        color: Colors.white,
                      ),
                      label: const Text(
                        "Add To Cart",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// Buy Now Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Buy Now Coming Soon"),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Colors.green,
                          width: 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        "Buy Now",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                                  ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildWeightChip(String weight) {
    final bool isSelected = selectedWeight == weight;

    return ChoiceChip(
      label: Text(weight),
      selected: isSelected,
      selectedColor: Colors.green,

      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black,
        fontWeight: FontWeight.bold,
      ),

      onSelected: (value) {
        setState(() {
          selectedWeight = weight;
        });
      },
    );
  }
}