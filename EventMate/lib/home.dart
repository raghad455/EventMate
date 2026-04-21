import 'package:event_management/main.dart';
import 'package:event_management/setting.dart';
import 'package:flutter/material.dart';
import 'TicketPage.dart';
import 'EventListPage.dart';
import 'setting.dart';
import 'registeredEvents.dart';
class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
     EventListPage(),
   const registeredEvents()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("الصفحة الرئيسية "),
        actions: [
          IconButton(onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsPage()),
            );

          }, icon:Icon(Icons.settings,color: Colors.black87,))
        ],
      ),
      body: appbackground(
          child: _pages[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.event), label: "الفعاليات"),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: "تذاكري"),
        ],
      ),
    );
  }
}

