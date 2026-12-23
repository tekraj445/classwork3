import 'package:classwork3/models/student_model.dart';
import 'package:material_ui/material_ui.dart';

class OutputPage extends StatefulWidget {
  const OutputPage({super.key, required this.students});

  final List<StudentModel> students;

  @override
  State<OutputPage> createState() => _OutputPageState();
}

class _OutputPageState extends State<OutputPage> {
  @override
  Widget build(BuildContext context) {
    final students = widget.students;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Students'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: students.isEmpty
          ? const Center(child: Text('No Data', style: TextStyle(fontSize: 24)))
          : ListView.separated(
              itemCount: students.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final student = students[index];
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text('${student.firstname} ${student.lastname}'),
                  subtitle: Text(student.city),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    tooltip: 'Delete',
                    onPressed: () {
                      setState(() => students.removeAt(index));
                    },
                  ),
                );
              },
            ),
    );
  }
}
