import 'package:flutter/material.dart';
import 'farmer_login_screen.dart';

class FarmerProfileScreen extends StatelessWidget {
  const FarmerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          "Farmer Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            // PART 2
            const CircleAvatar(
  radius: 55,
  backgroundColor: Colors.green,
  child: Icon(
    Icons.person,
    size: 70,
    color: Colors.white,
  ),
),

const SizedBox(height: 15),

const Text(
  "Siva Country Farm",
  style: TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 5),

const Text(
  "Owner : Siva Shankaran",
  style: TextStyle(
    color: Colors.grey,
    fontSize: 16,
  ),
),

const SizedBox(height: 10),

const Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [

    Icon(Icons.star,color: Colors.orange),

    Icon(Icons.star,color: Colors.orange),

    Icon(Icons.star,color: Colors.orange),

    Icon(Icons.star,color: Colors.orange),

    Icon(Icons.star_half,color: Colors.orange),

    SizedBox(width:5),

    Text(
      "4.8 Rating",
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    )

  ],
),

const SizedBox(height:25),

Card(

  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(15),
  ),

  child: Column(

    children: const [

      ListTile(

        leading: Icon(
          Icons.phone,
          color: Colors.green,
        ),

        title: Text("Mobile"),

        subtitle: Text("9876543210"),

      ),

      Divider(),

      ListTile(

        leading: Icon(
          Icons.email,
          color: Colors.green,
        ),

        title: Text("Email"),

        subtitle: Text("siva@gmail.com"),

      ),

      Divider(),

      ListTile(

        leading: Icon(
          Icons.location_on,
          color: Colors.green,
        ),

        title: Text("Location"),

        subtitle: Text("Salem, Tamil Nadu"),

      ),

      Divider(),

      ListTile(

        leading: Icon(
          Icons.home,
          color: Colors.green,
        ),

        title: Text("Farm"),

        subtitle: Text("Organic Country Chicken Farm"),

      ),

    ],

  ),

),

const SizedBox(height:30),

SizedBox(

  width: double.infinity,

  height: 50,

  child: ElevatedButton.icon(

    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
    ),

    onPressed: (){

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          content: Text("Edit Profile Coming Soon"),
        ),

      );

    },

    icon: const Icon(
      Icons.edit,
      color: Colors.white,
    ),

    label: const Text(
      "Edit Profile",
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
      ),
    ),

  ),

),

const SizedBox(height:15),

SizedBox(

  width: double.infinity,

  height: 50,

  child: OutlinedButton.icon(

    onPressed: (){

      Navigator.pushAndRemoveUntil(

        context,

        MaterialPageRoute(
          builder: (_) =>
              const FarmerLoginScreen(),
        ),

        (route)=>false,

      );

    },

    icon: const Icon(
      Icons.logout,
      color: Colors.red,
    ),

    label: const Text(
      "Logout",
      style: TextStyle(
        color: Colors.red,
        fontSize: 18,
      ),
    ),

  ),

),

          ],

        ),

      ),

    );

  }
}