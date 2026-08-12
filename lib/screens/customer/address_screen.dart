import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';

import '../../services/location_service.dart';
import '../../widgets/customer/address_form.dart';
import '../../widgets/customer/address_type_selector.dart';
import '../../widgets/customer/continue_button.dart';
import '../../widgets/customer/location_card.dart';
import 'payment_screen.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final LocationService _locationService = LocationService();

  final houseController = TextEditingController();
  final apartmentController = TextEditingController();
  final landmarkController = TextEditingController();

  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final pincodeController = TextEditingController();

  String fullAddress = "";
  bool loading = false;

  String selectedType = "Home";

  @override
  void dispose() {
    houseController.dispose();
    apartmentController.dispose();
    landmarkController.dispose();
    cityController.dispose();
    stateController.dispose();
    pincodeController.dispose();
    super.dispose();
  }

  Future<void> getCurrentLocation() async {
    setState(() {
      loading = true;
    });

    Placemark? place =
        await _locationService.getCurrentAddress();

    if (place != null) {
      setState(() {
        fullAddress =
            "${place.name}, ${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.postalCode}";

        cityController.text =
            place.locality ?? "";

        stateController.text =
            place.administrativeArea ?? "";

        pincodeController.text =
            place.postalCode ?? "";

        loading = false;
      });
    } else {
      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Unable to detect location",
          ),
        ),
      );
    }
  }

  void saveAddress() {
    if (houseController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter House Number",
          ),
        ),
      );
      return;
    }
    //print("Navigating to Payment Screen...");
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PaymentScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5FFF5),

      appBar: AppBar(
        title: const Text("Delivery Address"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// Google Map Placeholder
            Container(
              height: 180,
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius:
                    BorderRadius.circular(18),
              ),

              child: const Center(
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,

                  children: [

                    Icon(
                      Icons.map,
                      size: 60,
                      color: Colors.green,
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Google Map\n(Coming Soon)",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            LocationCard(
              address: fullAddress,
              loading: loading,
              onDetectLocation:
                  getCurrentLocation,
            ),

            const SizedBox(height: 20),

            AddressForm(
              houseController:
                  houseController,
              apartmentController:
                  apartmentController,
              landmarkController:
                  landmarkController,
              cityController:
                  cityController,
              stateController:
                  stateController,
              pincodeController:
                  pincodeController,
            ),

            const SizedBox(height: 20),

            AddressTypeSelector(
              selectedType:
                  selectedType,
              onChanged: (value) {
                setState(() {
                  selectedType = value;
                });
              },
            ),

            const SizedBox(height: 25),

            ContinueButton(
              onPressed: saveAddress,
            ),

            const SizedBox(height: 30),

          ],
        ),
      ),
    );
  }
}