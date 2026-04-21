import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'EventModel.dart';
import 'EventDetailsPage.dart';
import 'main.dart';

class EventListPage extends StatefulWidget {
  const EventListPage({Key? key}) : super(key: key);

  @override
  _EventListPageState createState() => _EventListPageState();
}

class _EventListPageState extends State<EventListPage> {
  final dbHelper = DatabaseHelper();
  List<EventModel> events = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    setState(() => isLoading = true);
    final data = await dbHelper.getAllEvents();
    setState(() {
      events = data;
      isLoading = false;
    });

    // عرض رسالة بعد التحديث
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("تم تحديث الفعاليات بنجاح ✅"),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green,
        ),
      );
    }

    print("✅ عدد الفعاليات المحمّلة: ${events.length}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("الفعاليات الحالية"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'تحديث القائمة',
            onPressed: _loadEvents,
          ),
        ],
      ),
      body: appbackground(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : events.isEmpty
            ? const Center(
          child: Text(
            "لا توجد فعاليات حالياً",
            style: TextStyle(fontSize: 18, color: Colors.black54),
          ),
        )
            : ListView.builder(
          itemCount: events.length,
          itemBuilder: (context, index) {
            final event = events[index];
            return Card(
              margin: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 6),
              elevation: 3,
              child: ListTile(
                title: Text(
                  event.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("📅 التاريخ: ${event.date}"),
                    Text("⏰ الوقت: ${event.time}"),
                    Text("📍 الموقع: ${event.location}"),
                    Text("👤 الجهة المقدمة: ${event.organizer}"),
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          EventDetailsPage(event: event),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
