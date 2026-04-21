import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'EventModel.dart';
import 'main.dart';

class ManageEventsPage extends StatefulWidget {
  const ManageEventsPage({Key? key}) : super(key: key);

  @override
  _ManageEventsPageState createState() => _ManageEventsPageState();
}

class _ManageEventsPageState extends State<ManageEventsPage> {
  final dbHelper = DatabaseHelper();
  List<EventModel> events = [];

  @override
  void initState() {
    super.initState();
    loadEvents();
  }

  Future<void> loadEvents() async {
    final data = await dbHelper.getAllEvents();
    setState(() {
      events = data;
    });
  }

  void addEvent(EventModel newEvent) async {
    await dbHelper.insertEvent(newEvent);
    loadEvents();
  }

  void editEvent(EventModel updatedEvent) async {
    await dbHelper.updateEvent(updatedEvent);
    loadEvents();
  }

  void deleteEvent(int id) async {
    await dbHelper.deleteEvent(id);
    loadEvents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: appbackground(
        child: ListView.builder(
          itemCount: events.length,
          itemBuilder: (context, index) {
            final event = events[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                title: Text(event.name),
                subtitle: Text("${event.organizer} - ${event.location}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.brown),
                      onPressed: () {
                        TextEditingController nameCtrl =
                        TextEditingController(text: event.name);
                        TextEditingController organizerCtrl =
                        TextEditingController(text: event.organizer);
                        TextEditingController locationCtrl =
                        TextEditingController(text: event.location);
                        TextEditingController timeCtrl =
                        TextEditingController(text: event.time);
                        TextEditingController dateCtrl =
                        TextEditingController(text: event.date);
                        TextEditingController descCtrl =
                        TextEditingController(text: event.description);

                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("تعديل الفعالية"),
                            content: SingleChildScrollView(
                              child: Column(
                                children: [
                                  TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "اسم الفعالية")),
                                  TextField(controller: organizerCtrl, decoration: const InputDecoration(labelText: "الجهة المقدمة")),
                                  TextField(controller: locationCtrl, decoration: const InputDecoration(labelText: "الموقع")),
                                  TextField(controller: timeCtrl, decoration: const InputDecoration(labelText: "الوقت")),
                                  TextField(controller: dateCtrl, decoration: const InputDecoration(labelText: "التاريخ")),
                                  TextField(controller: descCtrl, decoration: const InputDecoration(labelText: "الوصف")),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  editEvent(EventModel(
                                    id: event.id,
                                    name: nameCtrl.text,
                                    organizer: organizerCtrl.text,
                                    location: locationCtrl.text,
                                    time: timeCtrl.text,
                                    date: dateCtrl.text,
                                    description: descCtrl.text,
                                  ));
                                  Navigator.pop(context);
                                },
                                child: const Text("حفظ"),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey),
                      onPressed: () => deleteEvent(event.id!),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.brown,
        child: const Icon(Icons.add, color: Color(0xFFD4AF37)),
        onPressed: () {
          TextEditingController nameCtrl = TextEditingController();
          TextEditingController organizerCtrl = TextEditingController();
          TextEditingController locationCtrl = TextEditingController();
          TextEditingController timeCtrl = TextEditingController();
          TextEditingController dateCtrl = TextEditingController();
          TextEditingController descCtrl = TextEditingController();

          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("إضافة فعالية جديدة"),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "اسم الفعالية")),
                    TextField(controller: organizerCtrl, decoration: const InputDecoration(labelText: "الجهة المقدمة")),
                    TextField(controller: locationCtrl, decoration: const InputDecoration(labelText: "الموقع")),
                    TextField(controller: timeCtrl, decoration: const InputDecoration(labelText: "الوقت")),
                    TextField(controller: dateCtrl, decoration: const InputDecoration(labelText: "التاريخ")),
                    TextField(controller: descCtrl, decoration: const InputDecoration(labelText: "الوصف")),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    addEvent(EventModel(
                      name: nameCtrl.text,
                      organizer: organizerCtrl.text,
                      location: locationCtrl.text,
                      time: timeCtrl.text,
                      date: dateCtrl.text,
                      description: descCtrl.text,
                    ));
                    Navigator.pop(context);
                  },
                  child: const Text("إضافة"),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
