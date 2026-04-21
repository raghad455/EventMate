import 'package:event_management/main.dart';
import 'package:flutter/material.dart';
// import 'ManageEventsPage.dart';
import 'RegistrationReportsPage.dart';
import 'manageEvents.dart';
import 'manageUser.dart';
class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selectedIndex =2;

  final List<Widget> _pages = [
    const ManageEventsPage(),
    const RegistrationReportsPage(),
    const ManageUsersPage(),

  ];

  final List<String> _titles = [
    "إدارة الفعاليات",
    "تقارير التسجيل",
    "إدارة المستخدمين",

  ];
  void _onSelectPage(int index){
    setState(() {
      _selectedIndex=index;
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      
      drawer: Drawer(
        child: appbackground(
          child: ListView(
            children: [
              appbackground(
                child: const DrawerHeader(
                  child: Center(
                    child: Text("لوحة المشرف", style: TextStyle(color: Colors.white, fontSize: 20)),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.event),
                title: const Text("إدارة الفعاليات"),
                onTap: () =>_onSelectPage(0)
              ),
              ListTile(
                leading: const Icon(Icons.list),
                title: const Text("تقارير التسجيل"),
                  onTap: () =>_onSelectPage(1)
              ),
              ListTile(
                leading: const Icon(Icons.people),
                title: const Text("إدارة المستخدمين"),
                  onTap: () =>_onSelectPage(2)
              ),

            ],
          ),
        ),
      ),
      body: appbackground(child: _pages[_selectedIndex]),

    );

  }
}
