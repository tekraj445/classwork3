import 'package:classwork3/utils/mysnackbar.dart';
import 'package:classwork3/widgets/number_field.dart';
import 'package:classwork3/widgets/reset_button.dart';
import 'package:classwork3/widgets/result_card.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _formKey = GlobalKey<FormState>();
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();

  double? _result;

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  void _calculate(String operator) {
    if (!_formKey.currentState!.validate()) return;

    final first = double.parse(_firstController.text.trim());
    final second = double.parse(_secondController.text.trim());

    if (operator == '/' && second == 0) {
      setState(() => _result = null);
      showMySnackBar(
        context: context,
        message: 'Cannot divide by zero',
        color: Colors.red,
      );
      return;
    }

    setState(() {
      _result = switch (operator) {
        '+' => first + second,
        '-' => first - second,
        '*' => first * second,
        _ => first / second,
      };
    });
  }

  // Decimal ko sano galti (0.1 + 0.2) milaune ra pachadi ko ".0" hataune
  String _format(double value) {
    final text = double.parse(value.toStringAsPrecision(15)).toString();
    return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
  }

  Widget _buildButton(String label, String operator, Color color) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => _calculate(operator),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
          backgroundColor: color,
          foregroundColor: Colors.white,
        ),
        child: Text(label),
      ),
    );
  }

  void _reset() {
    // Pahila form reset garera error hataune, ani text khali garne
    _formKey.currentState!.reset();
    _firstController.clear();
    _secondController.clear();
    setState(() => _result = null);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NumberField(
              controller: _firstController,
              label: 'First number',
              icon: Icons.looks_one,
              allowNegative: true,
            ),
            const SizedBox(height: 20),
            NumberField(
              controller: _secondController,
              label: 'Second number',
              icon: Icons.looks_two,
              allowNegative: true,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _buildButton('Add', '+', Colors.blue),
                const SizedBox(width: 15),
                _buildButton('Subtract', '-', Colors.orange),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                _buildButton('Multiply', '*', Colors.green),
                const SizedBox(width: 15),
                _buildButton('Divide', '/', Colors.pink),
              ],
            ),
            const SizedBox(height: 15),
            ResetButton(onPressed: _reset),
            const SizedBox(height: 30),
            if (_result != null)
              ResultCard(result: 'Result: ${_format(_result!)}'),
          ],
        ),
      ),
    );
  }
}
