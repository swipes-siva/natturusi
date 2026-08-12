import 'package:flutter/material.dart';

class LocationCard extends StatelessWidget {
  final String address;
  final bool loading;
  final VoidCallback onDetectLocation;

  const LocationCard({
    super.key,
    required this.address,
    required this.loading,
    required this.onDetectLocation,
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

            const Row(
              children: [

                Icon(
                  Icons.location_on,
                  color: Colors.green,
                ),

                SizedBox(width: 8),

                Text(
                  "Current Location",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 15),

            Text(
              address.isEmpty
                  ? "Location not detected"
                  : address,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                onPressed: loading
                    ? null
                    : onDetectLocation,

                icon: const Icon(
                  Icons.my_location,
                  color: Colors.white,
                ),

                label: Text(
                  loading
                      ? "Detecting..."
                      : "Detect My Location",
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(
                    double.infinity,
                    50,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(12),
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