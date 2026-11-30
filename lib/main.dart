import 'package:flutter/material.dart';
import 'package:calculadora_grupo/presentacion/config/app_theme.dart';
import 'package:calculadora_grupo/presentacion/screens/calculator_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const CalculatorScreen(),
    );
  }
}