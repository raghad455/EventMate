//
// import 'package:event_management/main.dart';
// import 'package:flutter/material.dart';
// import 'package:qr_flutter/qr_flutter.dart';
// import 'package:screenshot/screenshot.dart';
// // import 'package:gallery_saver/gallery_saver.dart';
// import 'dart:io';
// // import 'package:path_provider/path_provider.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:pdf/pdf.dart';
//
// class TicketPage extends StatefulWidget {
//   final String fullName;
//   final DateTime birthDate;
//   final int age;
//   final String program;
//   final String major;
//   final String status;
//   final String degree;
//   final String eventName;
//
//   const TicketPage({
//     super.key,
//     required this.fullName,
//     required this.birthDate,
//     required this.age,
//     required this.program,
//     required this.major,
//     required this.status,
//     required this.degree,
//     required this.eventName,
//   });
//
//   @override
//   State<TicketPage> createState() => _TicketPageState();
// }
//
// class _TicketPageState extends State<TicketPage> {
//   final ScreenshotController screenshotController = ScreenshotController();
//
//   Future<void> saveAsImage() async {
//     final image = await screenshotController.capture();
//     if (image != null) {
//       // final directory = await getTemporaryDirectory();
//       // final filePath = "${directory.path}/ticket.png";
//       // File(filePath).writeAsBytesSync(image);
//       // await GallerySaver.saveImage(filePath, albumName: "MyTickets");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("✅ تم حفظ البطاقة كصورة")),
//       );
//     }
//   }
//
//   Future<void> saveAsPDF() async {
//     final pdf = pw.Document();
//     pdf.addPage(
//       pw.Page(
//         build: (pw.Context context) => pw.Center(
//           child: pw.Column(
//             children: [
//               pw.Text(widget.eventName,
//                   style: pw.TextStyle(
//                       fontSize: 20, fontWeight: pw.FontWeight.bold)),
//               pw.SizedBox(height: 10),
//               pw.Text("👤 ${widget.fullName}"),
//               pw.Text("🎂 ${widget.birthDate.toLocal()} (العمر: ${widget.age})"),
//               pw.Text("📘 البرنامج: ${widget.program}"),
//               pw.Text("🎓 التخصص: ${widget.major}"),
//               pw.Text("📌 الحالة: ${widget.status}"),
//               pw.Text("📖 الدرجة: ${widget.degree}"),
//             ],
//           ),
//         ),
//       ),
//     );
//
//     // final dir = await getTemporaryDirectory();
//     // final file = File("${dir.path}/ticket.pdf");
//     // await file.writeAsBytes(await pdf.save());
//   //
//   //   ScaffoldMessenger.of(context).showSnackBar(
//   //     SnackBar(content: Text("📄 تم حفظ البطاقة كـ PDF: ${file.path}")),
//   //   );
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("🎟️ بطاقة التسجيل")),
//       body: appbackground(
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Screenshot(
//                 controller: screenshotController,
//                 child: Card(
//                   elevation: 6,
//                   margin: const EdgeInsets.all(20),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16)),
//                   child: Padding(
//                     padding: const EdgeInsets.all(20),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(widget.eventName,
//                             style: const TextStyle(
//                                 fontSize: 20, fontWeight: FontWeight.bold)),
//                         const SizedBox(height: 10),
//                         Text("👤 ${widget.fullName}"),
//                         Text(
//                             "🎂 ${widget.birthDate.toLocal()} (العمر: ${widget.age})"),
//                         Text("📘 ${widget.program}"),
//                         Text("🎓 ${widget.major}"),
//                         Text("📌 ${widget.status}"),
//                         Text("📖 ${widget.degree}"),
//                         const SizedBox(height: 20),
//                         QrImageView(
//                           data:
//                           "الفعالية: ${widget.eventName}\nالاسم: ${widget.fullName}\nالعمر: ${widget.age}\nالبرنامج: ${widget.program}\nالتخصص: ${widget.major}\nالحالة: ${widget.status}\nالدرجة: ${widget.degree}",
//                           version: QrVersions.auto,
//                           size: 150,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton.icon(
//                 onPressed: saveAsImage,
//                 icon: const Icon(Icons.image),
//                 label: const Text("حفظ كصورة"),
//               ),
//               ElevatedButton.icon(
//                 onPressed: saveAsPDF,
//                 icon: const Icon(Icons.picture_as_pdf),
//                 label: const Text("حفظ كـ PDF"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//   @override
//   Widget build(Object context) {
//     // TODO: implement build
//     throw UnimplementedError();
//   }
//
// }

import 'package:event_management/main.dart';
import 'package:event_management/registeredEvents.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class TicketPage extends StatelessWidget {
  final String eventName;
  final Map<String, String> userData;

  const TicketPage({Key? key, required this.eventName, required this.userData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String qrData = "Event: $eventName\n"
        "Name: ${userData["name"]}\n"
        "Age: ${userData["age"]}\n"
        "Program: ${userData["program"]}\n"
        "Specialization: ${userData["specialization"]}\n"
        "Status: ${userData["status"]}\n"
        "Degree: ${userData["degree"]}\n"
        "Phone: ${userData["phone"]}\n"
        "Email: ${userData["email"]}";

    return Scaffold(
      appBar: AppBar(title: Text("تذاكري")),
      body: appbackground(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("الفعالية: $eventName", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                QrImageView(
                  data: qrData,
                  size: 200,
                  backgroundColor: Colors.white,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>registeredEvents(),
                      ),
                    );
                  },
                  child: Text("تحميل التذكرة"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

