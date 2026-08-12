import 'package:flutter/material.dart';

//import 'utils/app_theme.dart';
import 'package:nattu_rusi/utils/app_theme.dart';
import 'package:nattu_rusi/screens/splash/splash_screen.dart';
//import 'screens/splash/splash_screen.dart';
//import 'asset_test.dart';

void main() {
  runApp(const NattuRusiApp());
}

class NattuRusiApp extends StatelessWidget {
  const NattuRusiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Nattu Rusi',

      theme: AppTheme.lightTheme,

      home: const SplashScreen(),
     // home: const AssetTest(),
    );
  }
}