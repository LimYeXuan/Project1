import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final Widget bottomBar;

  const SettingsScreen({super.key, required this.bottomBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Text("fill up this page later"),
      bottomNavigationBar: bottomBar,
    );
  }
}