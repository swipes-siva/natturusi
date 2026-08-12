import 'package:flutter/material.dart';

import '../../widgets/dashboard/dashboard_card.dart';
import 'add_live_chicken_screen.dart';
//import 'add_live_chicken_screen.dart';
import 'add_egg_screen.dart';
import 'product/manage_products_screen.dart';
import 'farmer_orders_screen.dart';
import 'farmer_profile_screen.dart';
import 'farmer_login_screen.dart';

class FarmerDashboardScreen extends StatelessWidget {
  const FarmerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          "Farmer Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Welcome Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),

              child: const Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    "Welcome 👨‍🌾",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Siva Country Farm",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Today's Statistics",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [

                Expanded(
                  child: statCard(
                    "18",
                    "Live Chickens",
                    Icons.agriculture,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: statCard(
                    "250",
                    "Eggs",
                    Icons.egg,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [

                Expanded(
                  child: statCard(
                    "8",
                    "Orders",
                    Icons.shopping_cart,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: statCard(
                    "₹12K",
                    "Revenue",
                    Icons.currency_rupee,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Quick Actions",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GridView.count(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,

              children: [

                DashboardCard(
                  icon: Icons.agriculture,
                  title: "Add Live Chicken",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const AddLiveChickenScreen(),
                      ),
                    );
                  },
                ),

                DashboardCard(
                  icon: Icons.egg,
                  title: "Add Eggs",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const AddEggScreen(),
                      ),
                    );
                  },
                ),

                DashboardCard(
                  icon: Icons.inventory,
                  title: "Manage Products",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const ManageProductsScreen(),
                      ),
                    );
                  },
                ),

                DashboardCard(
                  icon: Icons.receipt_long,
                  title: "Orders",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const FarmerOrdersScreen(),
                      ),
                    );
                  },
                ),

                DashboardCard(
                  icon: Icons.person,
                  title: "Profile",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const FarmerProfileScreen(),
                      ),
                    );
                  },
                ),

                DashboardCard(
                  icon: Icons.logout,
                  title: "Logout",
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const FarmerLoginScreen(),
                      ),
                      (route) => false,
                    );
                  },
                ),

              ],
            ),

          ],
        ),
      ),
    );
  }

  Widget statCard(
      String value,
      String title,
      IconData icon,
      ) {

    return Card(
      elevation: 4,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),

      child: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [

            Icon(
              icon,
              color: Colors.green,
              size: 35,
            ),

            const SizedBox(height: 10),

            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              title,
              textAlign: TextAlign.center,
            ),

          ],
        ),
      ),
    );
  }
}

