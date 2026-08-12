import 'package:flutter/material.dart';

class AddEggScreen extends StatefulWidget {
  const AddEggScreen({super.key});

  @override
  State<AddEggScreen> createState() => _AddEggScreenState();
}

class _AddEggScreenState extends State<AddEggScreen> {

  final _formKey = GlobalKey<FormState>();

  final pricePerEggController = TextEditingController();
  final pricePerDozenController = TextEditingController();
  final stockController = TextEditingController();
  final descriptionController = TextEditingController();

  String selectedEggType = "Country Egg";

  final List<String> eggTypes = [
    "Country Egg",
    "Kadaknath Egg",
    "Aseel Egg",
    "Duck Egg",
  ];

  @override
  void dispose() {
    pricePerEggController.dispose();
    pricePerDozenController.dispose();
    stockController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: const Text(
          "Add Eggs",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Center(
                child: CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.green.shade100,
                  child: const Icon(
                    Icons.egg,
                    size: 50,
                    color: Colors.green,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Egg Information",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),
              // Egg Type
DropdownButtonFormField<String>(
  value: selectedEggType,
  decoration: InputDecoration(
    labelText: "Egg Type",
    prefixIcon: const Icon(Icons.egg),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  items: eggTypes.map((egg) {
    return DropdownMenuItem(
      value: egg,
      child: Text(egg),
    );
  }).toList(),
  onChanged: (value) {
    setState(() {
      selectedEggType = value!;
    });
  },
),

const SizedBox(height: 20),

// Price Per Egg
TextFormField(
  controller: pricePerEggController,
  keyboardType: TextInputType.number,
  decoration: InputDecoration(
    labelText: "Price Per Egg (₹)",
    prefixIcon: const Icon(Icons.currency_rupee),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
),

const SizedBox(height: 20),

// Price Per Dozen
TextFormField(
  controller: pricePerDozenController,
  keyboardType: TextInputType.number,
  decoration: InputDecoration(
    labelText: "Price Per Dozen (₹)",
    prefixIcon: const Icon(Icons.currency_rupee),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
),

const SizedBox(height: 20),

// Available Stock
TextFormField(
  controller: stockController,
  keyboardType: TextInputType.number,
  decoration: InputDecoration(
    labelText: "Available Stock",
    prefixIcon: const Icon(Icons.inventory),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
),

const SizedBox(height: 20),

// Description
TextFormField(
  controller: descriptionController,
  maxLines: 4,
  decoration: InputDecoration(
    labelText: "Description",
    alignLabelWithHint: true,
    prefixIcon: const Padding(
      padding: EdgeInsets.only(bottom: 70),
      child: Icon(Icons.description),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
),

const SizedBox(height: 20),

// Image Placeholder
Container(
  width: double.infinity,
  height: 180,
  decoration: BoxDecoration(
    color: Colors.green.shade50,
    borderRadius: BorderRadius.circular(15),
    border: Border.all(
      color: Colors.green,
      width: 2,
    ),
  ),
  child: const Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        Icons.add_photo_alternate,
        size: 60,
        color: Colors.green,
      ),
      SizedBox(height: 10),
      Text(
        "Upload Egg Image",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 5),
      Text(
        "(Firebase Later)",
        style: TextStyle(
          color: Colors.grey,
        ),
      ),
    ],
  ),
),

const SizedBox(height: 30),

// PART 3 STARTS HERE
SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    onPressed: () {

      if (pricePerEggController.text.isEmpty ||
          pricePerDozenController.text.isEmpty ||
          stockController.text.isEmpty ||
          descriptionController.text.isEmpty) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please fill all fields"),
            backgroundColor: Colors.red,
          ),
        );

        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text(
            "$selectedEggType added successfully!",
          ),
        ),
      );

      // Clear Form
      pricePerEggController.clear();
      pricePerDozenController.clear();
      stockController.clear();
      descriptionController.clear();

      setState(() {
        selectedEggType = "Country Egg";
      });

    },
    icon: const Icon(
      Icons.save,
      color: Colors.white,
    ),
    label: const Text(
      "Save Product",
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

const SizedBox(height: 20),

              // PART 2 STARTS HERE

            ],
          ),
        ),
      ),
    );
  }
}