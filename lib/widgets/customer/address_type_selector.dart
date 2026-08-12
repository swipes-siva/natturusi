import 'package:flutter/material.dart';

class AddressTypeSelector extends StatelessWidget {
  final String selectedType;
  final ValueChanged<String> onChanged;

  const AddressTypeSelector({
    super.key,
    required this.selectedType,
    required this.onChanged,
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
              "Save Address As",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                Expanded(
                  child: buildChip(
                    "Home",
                    Icons.home,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: buildChip(
                    "Work",
                    Icons.work,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: buildChip(
                    "Other",
                    Icons.location_on,
                  ),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildChip(String title, IconData icon) {
    final bool isSelected = selectedType == title;

    return GestureDetector(
      onTap: () {
        onChanged(title);
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.symmetric(
          vertical: 14,
        ),

        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green
              : Colors.white,

          borderRadius: BorderRadius.circular(12),

          border: Border.all(
            color: Colors.green,
          ),
        ),

        child: Column(
          children: [

            Icon(
              icon,
              color: isSelected
                  ? Colors.white
                  : Colors.green,
            ),

            const SizedBox(height: 5),

            Text(
              title,
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),
      ),
    );
  }
}