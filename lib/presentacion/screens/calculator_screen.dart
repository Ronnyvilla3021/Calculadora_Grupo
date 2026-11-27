import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // Estado de la calculadora
  String display = '0';
  double? firstNumber;
  String? operator;
  bool startNewNumber = true;

  // ===== Integrante 3 (Alizon): dígitos =====
  void _onDigit(String digit) {}

  // ===== Integrante 4 (Mateo): operaciones =====
  void _onOperator(String op) {}
  void _onEquals() {}

  // ===== Integrante 5 (Steven): limpiar, borrar, decimal, signo =====
  void _onClear() {}
  void _onDelete() {}
  void _onDecimal() {}
  void _onToggleSign() {}

  @override
  Widget build(BuildContext context) {
    // TODO(Integrante 3 - Alizon): pantalla y teclado con CalcButton
    return Scaffold(
      body: Center(child: Text(display)),
    );
  }
}