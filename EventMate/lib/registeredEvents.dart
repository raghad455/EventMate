
import 'dart:io';
import 'dart:typed_data';
import 'package:event_management/home.dart';
import 'package:event_management/main.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'RegistrationRepository.dart';
import 'home.dart';

class registeredEvents extends StatefulWidget {
  const registeredEvents({Key? key}) : super(key: key);

  @override
  State<registeredEvents> createState() => _registeredEventsState();
}

class _registeredEventsState extends State<registeredEvents> {

  Future<void> _saveAsImage(Uint8List imageBytes, String eventName) async {
    final dir = Directory.systemTemp; // بدون path_provider
    final file = File("${dir.path}/${eventName}_ticket.png");
    await file.writeAsBytes(imageBytes);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("تم حفظ التذكرة كصورة في: ${file.path}")),
    );
  }

  Future<void> _saveAsPdf(Uint8List imageBytes, String eventName) async {
    final pdf = pw.Document();
    final image = pw.MemoryImage(imageBytes); // فقط هنا PDF
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Image( image);
        },
      ),
    );

    final dir = Directory.systemTemp;
    final file = File("${dir.path}/${eventName}_ticket.pdf");
    await file.writeAsBytes(await pdf.save());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("تم حفظ التذكرة كـ PDF في: ${file.path}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final registeredEvents = RegistrationRepository.registeredEvents; // static access

    if (registeredEvents.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text("تذاكري")),
        body: const Center(child: Text("لم تشترك في أي فعالية بعد.")),
      );
    }
    if (registeredEvents.isEmpty) {
     return const Center(child: Text("لم تشترك في اي فعالية بعد "),);
    }

    return Scaffold(
      appBar: AppBar(title: const Text("تذاكري")),
      body: appbackground(
        child: ListView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: registeredEvents.length,
          itemBuilder: (context, index) {
            final event = registeredEvents[index];
            final qrData = "Event: ${event['eventName']}\n"
                "Name: ${event['name']}\n"
                "Age: ${event['age']}\n"
                "Program: ${event['program']}\n"
                "Specialization: ${event['specialization']}\n"
                "Status: ${event['status']}\n"
                "Degree: ${event['degree']}\n"
                "Phone: ${event['phone']}\n"
                "Email: ${event['email']}";

            final screenshotController = ScreenshotController();

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text(
                      event['eventName'],
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Screenshot(
                      controller: screenshotController,
                      child: Column(
                        children: [
                          QrImageView(
                            data: qrData,
                            size: 180,
                            backgroundColor: Colors.white,
                          ),
                          const SizedBox(height: 10),
                          Text(event['name'], style: const TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () async {
                            final imageBytes = await screenshotController.capture();
                            if (imageBytes != null) {
                              await _saveAsImage(imageBytes, event['eventName']);
                            }
                          },
                          icon: const Icon(Icons.image),
                          label: const Text("صورة"),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          onPressed: () async {
                            final imageBytes = await screenshotController.capture();
                            if (imageBytes != null) {
                              await _saveAsPdf(imageBytes, event['eventName']);
                            }
                          },
                          icon: const Icon(Icons.picture_as_pdf),
                          label: const Text("PDF"),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => const home()),
                        );
                      },
                      child: const Icon(Icons.exit_to_app),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );

  }
}

