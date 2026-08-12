import 'package:flutter/material.dart';

import '../../data/dummy_farmer_orders.dart';
import '../../models/farmer_order_model.dart';

class FarmerOrdersScreen extends StatefulWidget {
  const FarmerOrdersScreen({super.key});
  
  // @override
  // State<StatefulWidget> createState() {
  //   // TODO: implement createState
  //   throw UnimplementedError();
  // }

  @override
  State<FarmerOrdersScreen> createState() =>
      _FarmerOrdersScreenState();
}

class _FarmerOrdersScreenState
    extends State<FarmerOrdersScreen> {

  late List<FarmerOrderModel> orders;

  @override
  void initState() {
    super.initState();
    orders = List.from(dummyFarmerOrders);
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "Pending":
        return Colors.orange;

      case "Accepted":
        return Colors.blue;

      case "Preparing":
        return Colors.purple;

      case "Out for Delivery":
        return Colors.indigo;

      case "Delivered":
        return Colors.green;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: const Text(
          "Farmer Orders",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: orders.length,

        itemBuilder: (context, index) {

         FarmerOrderModel order = orders[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 5,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),

            child: Padding(
              padding: const EdgeInsets.all(15),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      CircleAvatar(
                        radius: 32,
                        backgroundColor:
                            Colors.green.shade100,

                        child: Icon(
                          order.category == "Eggs"
                              ? Icons.egg
                              : Icons.agriculture,
                          color: Colors.green,
                          size: 30,
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            Text(
                              order.customerName,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              order.productName,
                              style: const TextStyle(
                                fontSize: 17,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Order ID : ${order.orderId}",
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Phone : ${order.phoneNumber}",
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Quantity : ${order.quantity}",
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Amount : ₹${order.totalAmount.toStringAsFixed(0)}",
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Date : ${order.orderDate}",
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Address : ${order.address}",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: getStatusColor(order.status)
                          .withOpacity(0.15),
                      borderRadius:
                          BorderRadius.circular(25),
                    ),

                    child: Text(
                      order.status,
                      style: TextStyle(
                        color:
                            getStatusColor(order.status),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [

                      Expanded(
                        child: ElevatedButton.icon(
                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.green,
                          ),

                          onPressed: () {

                            setState(() {
                              order.status =
                                  "Accepted";
                            });

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              SnackBar(
                                content: Text(
                                  "${order.productName} Accepted",
                                ),
                              ),
                            );

                          },

                          icon: const Icon(
                            Icons.check,
                            color: Colors.white,
                          ),

                          label: const Text(
                            "Accept",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: OutlinedButton.icon(

                          onPressed: () {

                            showDialog(
                              context: context,

                              builder: (_) {

                                return AlertDialog(
                                  title: const Text(
                                      "Reject Order"),

                                  content: Text(
                                    "Reject ${order.productName}?",
                                  ),

                                  actions: [

                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(
                                            context);
                                      },

                                      child:
                                          const Text("No"),
                                    ),

                                    ElevatedButton(
                                      style:
                                          ElevatedButton
                                              .styleFrom(
                                        backgroundColor:
                                            Colors.red,
                                      ),

                                      onPressed: () {

                                        setState(() {
                                          orders.removeAt(
                                              index);
                                        });

                                        Navigator.pop(
                                            context);

                                      },

                                      child: const Text(
                                        "Yes",
                                        style: TextStyle(
                                          color:
                                              Colors.white,
                                        ),
                                      ),
                                    ),

                                  ],
                                );
                              },
                            );

                          },

                          icon: const Icon(
                            Icons.close,
                            color: Colors.red,
                          ),

                          label: const Text(
                            "Reject",
                          ),
                        ),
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