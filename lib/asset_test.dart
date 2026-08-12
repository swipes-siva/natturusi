import 'package:flutter/material.dart';

class AssetTest extends StatelessWidget {
  const AssetTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder<String>(
          future: DefaultAssetBundle.of(context)
              .loadString('assets/animations/customer.json'),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text("ERROR: ${snapshot.error}");
            }

            if (!snapshot.hasData) {
              return const CircularProgressIndicator();
            }

            return const Text("Asset Loaded Successfully");
          },
        ),
      ),
    );
  }
}