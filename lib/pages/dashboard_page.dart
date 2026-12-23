import 'package:classwork3/pages/area_of_circle_page.dart';
import 'package:classwork3/pages/arithmetic_page.dart';
import 'package:classwork3/pages/simple_interest_page.dart';
import 'package:classwork3/pages/student_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Widget> _lstBottomScreen = const [
    AreaOfCirclePage(),
    ArithmeticPage(),
    SimpleInterestPage(),
    StudentDetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard'), centerTitle: true),
      // IndexedStack le tab change garda pani harek page ko data jogaera rakhcha
      body: IndexedStack(index: _selectedIndex, children: _lstBottomScreen),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: ' AreaOfCircle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'Interest'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Student'),
        ],
        backgroundColor: Colors.amber,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          // Arko page ma janu aghi keyboard banda garne
          FocusManager.instance.primaryFocus?.unfocus();
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
