import 'package:flutter/material.dart';
import 'menu_screen.dart';

void main() {
  runApp(const Vender_machineApp());
}

class Vender_machineApp extends StatelessWidget {
  const Vender_machineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MenuScreen(),
    );
  }
}
