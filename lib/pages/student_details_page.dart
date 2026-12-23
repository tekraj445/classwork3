import 'package:classwork3/models/student_model.dart';
import 'package:classwork3/pages/output_page.dart';
import 'package:classwork3/utils/mysnackbar.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();

  final List<StudentModel> _students = [];
  String? _selectedCity;

  // Dropdown ma city haru ko list dekhauna
  final List<DropdownMenuItem<String>> _cities = const [
    DropdownMenuItem(value: 'Chitwan', child: Text('Chitwan')),
    DropdownMenuItem(value: 'Kathmandu', child: Text('Kathmandu')),
    DropdownMenuItem(value: 'Pokhara', child: Text('Pokhara')),
  ];

  @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }

  void _addStudent() {
    if (!_formKey.currentState!.validate()) return;

    final student = StudentModel(
      firstname: _fnameController.text.trim(),
      lastname: _lnameController.text.trim(),
      city: _selectedCity!,
    );

    setState(() => _students.add(student));

    // Naam khali garne, tara arko student ko lagi city select nai rakhne
    _fnameController.clear();
    _lnameController.clear();

    showMySnackBar(
      context: context,
      message: '${student.firstname} ${student.lastname} added',
    );
  }

  Future<void> _viewStudents() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => OutputPage(students: _students)),
    );
    // Output page ma student delete bhayeko huna sakcha
    if (mounted) setState(() {});
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
      fillColor: Colors.grey.shade50,
    );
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
            TextFormField(
              controller: _fnameController,
              decoration: _decoration('First Name', Icons.person),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter first name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _lnameController,
              decoration: _decoration('Last Name', Icons.person_outline),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter last name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              items: _cities,
              onChanged: (value) {
                _selectedCity = value;
              },
              decoration: _decoration('City', Icons.location_city),
              validator: (value) {
                if (value == null) {
                  return 'Please select a city';
                }
                return null;
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _addStudent,
              icon: const Icon(Icons.add),
              label: const Text('Add Student'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: _viewStudents,
              icon: const Icon(Icons.visibility),
              label: const Text('View Students'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'Total students: ${_students.length}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
