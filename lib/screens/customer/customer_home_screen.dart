import 'package:flutter/material.dart';

import '../../data/dummy_products.dart';
import '../../widgets/customer/category_card.dart';
import '../../widgets/customer/home_banner.dart';
import '../../widgets/customer/offer_banner.dart';
import '../../widgets/customer/product_card.dart';
import 'package:nattu_rusi/screens/customer/cart_screen.dart';
import '../../widgets/customer/search_bar_widget.dart';
import 'package:nattu_rusi/screens/customer/product_details_screen.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final TextEditingController searchController = TextEditingController();

  int selectedBottomIndex = 0;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,

        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Deliver To",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),

            SizedBox(height: 3),

            Row(
              children: [

                Icon(
                  Icons.location_on,
                  color: Colors.green,
                  size: 18,
                ),

                SizedBox(width: 5),

                Text(
                  "Home",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

              ],
            ),

          ],
        ),

        actions: [

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: Colors.green,
            ),
          ),

        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
                            // Home Banner
              const HomeBanner(
                customerName: "Siva",
              ),

              const SizedBox(height: 20),

              // Search Bar
              SearchBarWidget(
                controller: searchController,
                onChanged: (value) {},
              ),

              const SizedBox(height: 20),

              // Offer Banner
              const OfferBanner(),

              const SizedBox(height: 25),

              const Text(
                "Categories",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [

                    CategoryCard(
                      title: "Live Chicken",
                      icon: Icons.agriculture,
                      onTap: () {},
                    ),

                    const SizedBox(width: 12),

                    CategoryCard(
                      title: "Eggs",
                      icon: Icons.egg,
                      onTap: () {},
                    ),

                    const SizedBox(width: 12),

                    CategoryCard(
                      title: "Chicken Meat",
                      icon: Icons.set_meal,
                      onTap: () {},
                    ),

                    const SizedBox(width: 12),

                    CategoryCard(
                      title: "Offers",
                      icon: Icons.local_offer,
                      onTap: () {},
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Popular Products",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),
                            GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length,

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.50,
                ),

                itemBuilder: (context, index) {
                  return ProductCard(
                    product: products[index],

                    onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ProductDetailsScreen(
        product: products[index],
      ),
    ),
  );
},

                    onAddToCart: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const CartScreen(),
    ),
  );
},
                  );
                },
              ),

              const SizedBox(height: 20),
                          ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedBottomIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          setState(() {
            selectedBottomIndex = index;
          });

          switch (index) {
            case 0:
              break;

            case 1:
  print("Cart button clicked");

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const CartScreen(),
    ),
  );

  break;
              

            case 2:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Orders Screen Coming Soon"),
                ),
              );
              break;

            case 3:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Profile Screen Coming Soon"),
                ),
              );
              break;
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}