import 'package:flutter/material.dart';
import 'screens/Dashboard_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Assignment 4',
      home: DashboardScreen(),
    );
  }
}