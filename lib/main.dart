import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'config/app_theme.dart';
import 'presentation/screens/dashboard_screen.dart';

void main() {
  // Wrap the root widget with ProviderScope for Riverpod
  runApp(const ProviderScope(child: ShopFloorApp()));
}

class ShopFloorApp extends StatelessWidget {
  const ShopFloorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shop-Floor Monitoring App',
      debugShowCheckedModeBanner: false,
      theme: appTheme, // Use the professional theme configuration
      home: const DashboardScreen(),
    );
  }
}
