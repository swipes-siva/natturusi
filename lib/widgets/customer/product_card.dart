import 'package:flutter/material.dart';

import '../../models/product_model.dart';
import '../../screens/customer/product_details_screen.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(
              product: product,
            ),
          ),
        );

        onTap();
      },

      child: Container(
        width: double.infinity,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 8,
              offset: const Offset(2, 3),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// Product Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),

              child: Image.asset(
                product.image,
                width: double.infinity,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    /// Product Name
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    /// Rating
                    Row(
                      children: [

                        const Icon(
                          Icons.star,
                          color: Colors.orange,
                          size: 16,
                        ),

                        const SizedBox(width: 4),

                        Text(
                          product.rating.toString(),
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    /// Price
                    Row(
                      children: [

                        Text(
                          "₹${product.discountPrice.toStringAsFixed(0)}",
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                        const SizedBox(width: 6),

                        Text(
                          "₹${product.price.toStringAsFixed(0)}",
                          style: const TextStyle(
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    /// Stock
                    Row(
                      children: [

                        Icon(
                          product.inStock
                              ? Icons.check_circle
                              : Icons.cancel,
                          color: product.inStock
                              ? Colors.green
                              : Colors.red,
                          size: 16,
                        ),

                        const SizedBox(width: 4),

                        Text(
                          product.inStock
                              ? "In Stock"
                              : "Out of Stock",
                          style: TextStyle(
                            color: product.inStock
                                ? Colors.green
                                : Colors.red,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    SizedBox(
                      width: double.infinity,
                      height: 38,

                      child: ElevatedButton.icon(
                        onPressed:
                            product.inStock ? onAddToCart : null,

                        icon: const Icon(
                          Icons.shopping_cart,
                          size: 18,
                          color: Colors.white,
                        ),

                        label: const Text(
                          "Add",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}