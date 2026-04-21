
import 'package:event_management/main.dart';
import 'package:flutter/material.dart';

class RegistrationReportsPage extends StatelessWidget {
  const RegistrationReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // بيانات مؤقتة (لاحقاً تجي من قاعدة البيانات)
    final List<Map<String, String>> registrations = [
      {"name": "أحمد علي", "event": "مؤتمر Flutter"},
      {"name": "منى محمد", "event": "ورشة ذكاء اصطناعي"},
    ];

    return Scaffold(
      body: appbackground(
        child: ListView.builder(
          itemCount: registrations.length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                title: Text(registrations[index]["name"]!),
                subtitle: Text("فعالية: ${registrations[index]["event"]}"),
              ),
            );
          },
        ),
      ),
    );
  }
}


