import 'package:flutter/material.dart';
//import '../customer/customer_register_screen.dart';
import '../customer/customer_login_screen.dart';
import '../farmer/farmer_login_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String selectedRole = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              const SizedBox(height: 40),

              Image.asset(
                "assets/images/logo.png",
                height: 180,
              ),

              const SizedBox(height: 20),

              const Text(
                "Welcome to Nattu Rusi",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Fresh Country Chicken Directly From Farm",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 50),

              buildRoleCard(
                title: "Customer",
                subtitle: "Buy Fresh Country Chicken",
                icon: Icons.shopping_basket,
              ),

              const SizedBox(height: 20),

              buildRoleCard(
                title: "Farmer",
                subtitle: "Sell Your Country Chicken",
                icon: Icons.agriculture,
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
               onPressed: () {

  if (selectedRole == "Customer") {

   Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const CustomerLoginScreen(),
  ),
);

  } else if (selectedRole == "Farmer") {

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const FarmerLoginScreen(),
    ),
  );

} else {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please select Customer or Farmer"),
      ),
    );

  }

},
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildRoleCard({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    bool isSelected = selectedRole == title;

    return InkWell(
      onTap: () {
        setState(() {
          selectedRole = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(15),

          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey.shade300,
            width: 2,
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 8,
            ),
          ],
        ),

        child: Row(
          children: [

            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.green.shade100,

              child: Icon(
                icon,
                color: Colors.green,
              ),
            ),

            const SizedBox(width: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(subtitle),
                ],
              ),
            ),

            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 30,
              ),
          ],
        ),
      ),
    );
  }
}