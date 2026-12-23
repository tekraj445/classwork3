import 'package:classwork3/utils/calculations.dart';
import 'package:classwork3/widgets/number_field.dart';
import 'package:classwork3/widgets/reset_button.dart';
import 'package:classwork3/widgets/result_card.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final _formKey = GlobalKey<FormState>();
  final _radiusController = TextEditingController();

  double? _area;

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _area = areaOfCircle(radius: double.parse(_radiusController.text.trim()));
    });
  }

  void _reset() {
    // Pahila form reset garera error hataune, ani text khali garne
    _formKey.currentState!.reset();
    _radiusController.clear();
    setState(() => _area = null);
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
              controller: _radiusController,
              label: 'Radius',
              icon: Icons.circle_outlined,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculate,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Calculate Area'),
            ),
            const SizedBox(height: 15),
            ResetButton(onPressed: _reset),
            const SizedBox(height: 30),
            if (_area != null)
              ResultCard(result: 'Area: ${_area!.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }
}
