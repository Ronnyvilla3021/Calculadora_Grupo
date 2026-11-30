import 'package:flutter/material.dart';
import 'package:calculadora_grupo/presentacion/widgets/calc_button.dart';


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
  
void _onDigit(String digit) {
  setState(() {
    if (startNewNumber || display == '0') {
      display = digit;
      startNewNumber = false;
    } else {
      display += digit;
    }
  });
}

  // ===== Integrante 4 (Mateo): operaciones =====
  void _onOperator(String op) {}
  void _onEquals() {}

  // ===== Integrante 5 (Steven): limpiar, borrar, decimal, signo =====
  void _onClear() {
    setState(() {
      display = '0';
      firstNumber = null;
      operator = null;
      startNewNumber = true;
    });
  }

  void _onDelete() {
    if (startNewNumber) return;
    setState(() {
      display = display.substring(0, display.length - 1);
      if (display.isEmpty || display == '-') {
        display = '0';
        startNewNumber = true;
      }
    });
  }

  void _onDecimal() {
    if (!startNewNumber && display.contains('.')) return;
    setState(() {
      if (startNewNumber) {
        display = '0.';
        startNewNumber = false;
      } else {
        display += '.';
      }
    });
  }

  void _onToggleSign() {
    if (display == '0' || display == 'Error') return;
    setState(() {
      if (display.startsWith('-')) {
        display = display.substring(1);
      } else {
        display = '-$display';
      }
    });
  }

  
@override
Widget build(BuildContext context) {
  final colors = Theme.of(context).colorScheme;

  return Scaffold(
    appBar: AppBar(
      title: const Text('Calculadora'),
      centerTitle: true,
    ),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 420,
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                // Pantalla de la calculadora
                Expanded(
                  child: Container(
                    width: double.infinity,
                    alignment: Alignment.bottomRight,
                    padding: const EdgeInsets.all(16),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        display,
                        key: const Key('display'),
                        style: const TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                ),

                // Primera fila
                Row(
                  children: [
                    CalcButton(
                      text: 'C',
                      backgroundColor: colors.secondary,
                      textColor: colors.onSecondary,
                      onPressed: _onClear,
                    ),
                    CalcButton(
                      text: '⌫',
                      backgroundColor: colors.secondary,
                      textColor: colors.onSecondary,
                      onPressed: _onDelete,
                    ),
                    CalcButton(
                      text: '±',
                      backgroundColor: colors.secondary,
                      textColor: colors.onSecondary,
                      onPressed: _onToggleSign,
                    ),
                    CalcButton(
                      text: '÷',
                      backgroundColor: colors.primary,
                      textColor: colors.onPrimary,
                      onPressed: () => _onOperator('÷'),
                    ),
                  ],
                ),

                // Segunda fila
                Row(
                  children: [
                    CalcButton(
                      text: '7',
                      onPressed: () => _onDigit('7'),
                    ),
                    CalcButton(
                      text: '8',
                      onPressed: () => _onDigit('8'),
                    ),
                    CalcButton(
                      text: '9',
                      onPressed: () => _onDigit('9'),
                    ),
                    CalcButton(
                      text: '×',
                      backgroundColor: colors.primary,
                      textColor: colors.onPrimary,
                      onPressed: () => _onOperator('×'),
                    ),
                  ],
                ),

                // Tercera fila
                Row(
                  children: [
                    CalcButton(
                      text: '4',
                      onPressed: () => _onDigit('4'),
                    ),
                    CalcButton(
                      text: '5',
                      onPressed: () => _onDigit('5'),
                    ),
                    CalcButton(
                      text: '6',
                      onPressed: () => _onDigit('6'),
                    ),
                    CalcButton(
                      text: '−',
                      backgroundColor: colors.primary,
                      textColor: colors.onPrimary,
                      onPressed: () => _onOperator('−'),
                    ),
                  ],
                ),

                // Cuarta fila
                Row(
                  children: [
                    CalcButton(
                      text: '1',
                      onPressed: () => _onDigit('1'),
                    ),
                    CalcButton(
                      text: '2',
                      onPressed: () => _onDigit('2'),
                    ),
                    CalcButton(
                      text: '3',
                      onPressed: () => _onDigit('3'),
                    ),
                    CalcButton(
                      text: '+',
                      backgroundColor: colors.primary,
                      textColor: colors.onPrimary,
                      onPressed: () => _onOperator('+'),
                    ),
                  ],
                ),

                // Quinta fila
                Row(
                  children: [
                    CalcButton(
                      text: '0',
                      flex: 2,
                      onPressed: () => _onDigit('0'),
                    ),
                    CalcButton(
                      text: '.',
                      onPressed: _onDecimal,
                    ),
                    CalcButton(
                      text: '=',
                      backgroundColor: colors.primary,
                      textColor: colors.onPrimary,
                      onPressed: _onEquals,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

}