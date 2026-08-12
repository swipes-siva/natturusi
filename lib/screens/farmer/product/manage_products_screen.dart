import 'package:flutter/material.dart';
import '../../../data/dummy_products_farmer.dart';
import '../../../models/farmer_product_model.dart';

class ManageProductsScreen extends StatefulWidget {
  const ManageProductsScreen({super.key});

  @override
  State<ManageProductsScreen> createState() =>
      _ManageProductsScreenState();
}

class _ManageProductsScreenState extends State<ManageProductsScreen> {
  late List<FarmerProductModel> productList;

  @override
  void initState() {
    super.initState();
    productList = List.from(farmerProducts);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: const Text(
          "Manage Products",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: productList.length,
        itemBuilder: (context, index) {

          final product = productList[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),

            child: Padding(
              padding: const EdgeInsets.all(15),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.green.shade100,

                    child: Icon(
                      product.category == "Live Chicken"
                          ? Icons.agriculture
                          : Icons.egg,
                      color: Colors.green,
                      size: 35,
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius:
                                BorderRadius.circular(20),
                          ),

                          child: Text(
                            product.category,
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Price : ₹${product.price}",
                          style: const TextStyle(
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "Stock : ${product.stock}",
                          style: const TextStyle(
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [

                            Icon(
                              Icons.check_circle,
                              color: product.stock > 0
                                  ? Colors.green
                                  : Colors.red,
                              size: 18,
                            ),

                            const SizedBox(width: 5),

                            Text(
                              product.stock > 0
                                  ? "Available"
                                  : "Out of Stock",
                              style: TextStyle(
                                color: product.stock > 0
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                          ],
                        ),

                      ],
                    ),
                  ),

                  // PART 2 STARTS HERE
                  PopupMenuButton<String>(
  onSelected: (value) {
    if (value == "edit") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Edit ${product.name} feature coming soon",
          ),
        ),
      );
    } else if (value == "delete") {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Delete Product"),
            content: Text(
              "Are you sure you want to delete ${product.name}?",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () {
                  setState(() {
                    productList.removeAt(index);
                  });

                  Navigator.pop(context);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.red,
                      content: Text(
                        "${product.name} deleted successfully",
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Delete",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          );
        },
      );
    }
  },
  itemBuilder: (context) => [
    const PopupMenuItem(
      value: "edit",
      child: Text("Edit"),
    ),
    const PopupMenuItem(
      value: "delete",
      child: Text("Delete"),
    ),
  ],
),

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}