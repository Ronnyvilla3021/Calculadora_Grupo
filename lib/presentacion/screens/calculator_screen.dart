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

  // Realizar las operaciones aritméticas.
  double? _calculate(double a, double b, String op) {
    double result;

    switch (op) {
      case '+':
        result = a + b;
        break;

      case '−':
        result = a - b;
        break;

      case '×':
        result = a * b;
        break;

      case '÷':
        if (b == 0) return null;
        result = a / b;
        break;

      default:
        return null;
    }

    return result.isFinite ? result : null;
  }

  // Formatear el resultado con máximo 8 decimales.
  String _formatResult(double value) {
    String result = value.toStringAsFixed(8);

    if (result.contains('.') && !result.contains('e')) {
      result = result.replaceFirst(RegExp(r'0+$'), '');
      result = result.replaceFirst(RegExp(r'\.$'), '');
    }

    return result == '-0' ? '0' : result;
  }

  // Controlar errores y restablecer las variables.
  void _showError() {
    display = 'Error';
    firstNumber = null;
    operator = null;
    startNewNumber = true;
  }

  // Gestionar los operadores y operaciones encadenadas.
  void _onOperator(String op) {
    final current = double.tryParse(display);

    if (current == null) return;

    setState(() {
      if (firstNumber != null &&
          operator != null &&
          !startNewNumber) {
        final result = _calculate(
          firstNumber!,
          current,
          operator!,
        );

        if (result == null) {
          _showError();
          return;
        }

        display = _formatResult(result);
        firstNumber = result;
      } else {
        firstNumber = current;
      }

      operator = op;
      startNewNumber = true;
    });
  }

  // Calcular y mostrar el resultado final.
  void _onEquals() {
    if (firstNumber == null || operator == null) return;

    final current = double.tryParse(display);

    if (current == null) return;

    setState(() {
      final result = _calculate(
        firstNumber!,
        current,
        operator!,
      );

      if (result == null) {
        _showError();
        return;
      }

      display = _formatResult(result);
      firstNumber = null;
      operator = null;
      startNewNumber = true;
    });
  }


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