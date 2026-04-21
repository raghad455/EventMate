
import 'package:event_management/TicketPage.dart';
import 'package:event_management/main.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'RegistrationRepository.dart';

class RegisterEventPage extends StatefulWidget {
  final String eventName;

  const RegisterEventPage({Key? key, required this.eventName}) : super(key: key);

  @override
  _RegisterEventPageState createState() => _RegisterEventPageState();
}

class _RegisterEventPageState extends State<RegisterEventPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers لكل TextFormField
  final TextEditingController fullNameCtrl = TextEditingController();
  final TextEditingController programCtrl = TextEditingController();
  final TextEditingController specializationCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();

  DateTime? birthDate;
  int age = 0;
  String status = "طالب";
  String degree = "بكالوريوس";

  // دالة لحساب العمر من تاريخ الميلاد
  void calculateAge(DateTime birth) {
    DateTime today = DateTime.now();
    int calculatedAge = today.year - birth.year;
    if (today.month < birth.month || (today.month == birth.month && today.day < birth.day)) {
      calculatedAge--;
    }
    setState(() {
      age = calculatedAge;
    });
  }

  Future<void> pickBirthDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() {
        birthDate = date;
      });
      calculateAge(date);
    }
  }

  void registerEvent() {
    if (_formKey.currentState!.validate() && birthDate != null) {
      // حفظ التسجيل في Repository
      RegistrationRepository.registeredEvents.add({
        "eventName": widget.eventName,
        "name": fullNameCtrl.text,
        "age": age.toString(),
        "program": programCtrl.text,
        "specialization": specializationCtrl.text,
        "status": status,
        "degree": degree,
        "phone": phoneCtrl.text,
        "email": emailCtrl.text,
      });

      // الانتقال لصفحة التذاكر
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => TicketPage(
            eventName: widget.eventName,
            userData: {
              "name": fullNameCtrl.text,
              "age": age.toString(),
              "program": programCtrl.text,
              "specialization": specializationCtrl.text,
              "status": status,
              "degree": degree,
              "phone": phoneCtrl.text,
              "email": emailCtrl.text,
            },
          ),
        ),
      );
    } else if (birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("الرجاء اختيار تاريخ الميلاد")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("التسجيل في ${widget.eventName}")),
      body: appbackground(
        child: SizedBox.expand(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: fullNameCtrl,
                      decoration: const InputDecoration(labelText: "الاسم الكامل"),
                      validator: (v) => v!.isEmpty ? "مطلوب" : null,
                    ),
                    ListTile(
                      title: Text(birthDate == null
                          ? "تاريخ الميلاد"
                          : DateFormat("yyyy-MM-dd").format(birthDate!)),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () => pickBirthDate(context),
                    ),
                    if (birthDate != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text("العمر: $age سنة",
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                      ),
                    TextFormField(
                      controller: programCtrl,
                      decoration: const InputDecoration(labelText: "البرنامج الدراسي"
                      ,hintText: "مثال بكالوريورس علوم حاسوب",hintStyle:TextStyle(color: Colors.grey)),
                    ),
                    TextFormField(
                      controller: specializationCtrl,
                      decoration: const InputDecoration(labelText: "التخصص"),
                    ),
                    DropdownButtonFormField(
                      value: status,
                      decoration: const InputDecoration(labelText: "الحالة"),
                      items: ["طالب", "خريج", "موظف", "باحث"]
                          .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                          .toList(),
                      onChanged: (v) => setState(() {
                        status = v!;
                      }),
                    ),
                    DropdownButtonFormField(
                      value: degree,
                      decoration: const InputDecoration(labelText: "الدرجة العلمية"),
                      items: ["بكالوريوس", "ماجستير", "دكتوراه"]
                          .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                          .toList(),
                      onChanged: (v) => setState(() {
                        degree = v!;
                      }),
                    ),
                    TextFormField(
                      controller: phoneCtrl,
                      decoration: const InputDecoration(labelText: "رقم الهاتف"),
                    ),
                    TextFormField(
                      controller: emailCtrl,
                      decoration: const InputDecoration(labelText: "البريد الإلكتروني"),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      child: const Text("تأكيد التسجيل"),
                      onPressed: registerEvent,
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

