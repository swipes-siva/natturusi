import 'package:flutter/material.dart';

class AddressForm extends StatelessWidget {
  final TextEditingController houseController;
  final TextEditingController apartmentController;
  final TextEditingController landmarkController;
  final TextEditingController cityController;
  final TextEditingController stateController;
  final TextEditingController pincodeController;

  const AddressForm({
    super.key,
    required this.houseController,
    required this.apartmentController,
    required this.landmarkController,
    required this.cityController,
    required this.stateController,
    required this.pincodeController,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Delivery Details",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: houseController,
              decoration: const InputDecoration(
                labelText: "House Number *",
                prefixIcon: Icon(Icons.home),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: apartmentController,
              decoration: const InputDecoration(
                labelText: "Apartment / Flat",
                prefixIcon: Icon(Icons.apartment),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: landmarkController,
              decoration: const InputDecoration(
                labelText: "Landmark",
                prefixIcon: Icon(Icons.place),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: cityController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "City",
                prefixIcon: Icon(Icons.location_city),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: stateController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "State",
                prefixIcon: Icon(Icons.map),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: pincodeController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Pincode",
                prefixIcon: Icon(Icons.pin_drop),
                border: OutlineInputBorder(),
              ),
            ),

          ],
        ),
      ),
    );
  }
}