import 'package:flutter/material.dart';
import 'screens/home/grab_home_screen.dart';

void main() {
  runApp(const GrabCloneApp());
}

class GrabCloneApp extends StatelessWidget {
  const GrabCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GrabHomeScreen(),
    );
  }
}