import 'package:material_ui/material_ui.dart';

/// Number matra line text field. Sabai calculation page ma yehi use huncha.
class NumberField extends StatelessWidget {
  const NumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.allowNegative = false,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool allowNegative;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(
        decimal: true,
        signed: allowNegative,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: 'Enter ${label.toLowerCase()}',
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter ${label.toLowerCase()}';
        }
        final number = double.tryParse(value.trim());
        if (number == null || !number.isFinite) {
          return 'Please enter a valid number';
        }
        if (!allowNegative && number < 0) {
          return '$label cannot be negative';
        }
        return null;
      },
    );
  }
}
