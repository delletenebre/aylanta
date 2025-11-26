import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final Widget child;

  const HomePage({super.key, required this.child});

  @override
  Widget build(context) {
    return Scaffold(body: child);
  }
}
