import 'package:classwork3/utils/calculations.dart';
import 'package:classwork3/widgets/number_field.dart';
import 'package:classwork3/widgets/reset_button.dart';
import 'package:classwork3/widgets/result_card.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _formKey = GlobalKey<FormState>();
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();

  double? _interest;

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _interest = simpleInterest(
        principal: double.parse(_principalController.text.trim()),
        rate: double.parse(_rateController.text.trim()),
        time: double.parse(_timeController.text.trim()),
      );
    });
  }

  void _reset() {
    // Pahila form reset garera error hataune, ani text khali garne
    _formKey.currentState!.reset();
    _principalController.clear();
    _rateController.clear();
    _timeController.clear();
    setState(() => _interest = null);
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
              controller: _principalController,
              label: 'Principal',
              icon: Icons.money,
            ),
            const SizedBox(height: 20),
            NumberField(
              controller: _rateController,
              label: 'Rate (%)',
              icon: Icons.percent,
            ),
            const SizedBox(height: 20),
            NumberField(
              controller: _timeController,
              label: 'Time (years)',
              icon: Icons.calendar_today,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculate,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Calculate Interest'),
            ),
            const SizedBox(height: 15),
            ResetButton(onPressed: _reset),
            const SizedBox(height: 30),
            if (_interest != null)
              ResultCard(
                result: 'Simple Interest: ${_interest!.toStringAsFixed(2)}',
              ),
          ],
        ),
      ),
    );
  }
}
