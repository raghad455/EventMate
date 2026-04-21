//
// import 'package:event_management/main.dart';
// import 'package:flutter/material.dart';
// import 'user_model.dart'; // الكلاس اللي فوق
// import 'database_helper.dart';
//
//
// class ManageUsersPage extends StatefulWidget {
//   const ManageUsersPage({super.key});
//
//   @override
//   State<ManageUsersPage> createState() => _ManageUsersPageState();
// }
//
// class _ManageUsersPageState extends State<ManageUsersPage> {
//   List<UserModel> users = [
//     UserModel(
//       fullName: "رغد الجوفي ",
//       email: "raghad@test.com",
//       phone: "733333333",
//       username: "mona",
//       password: "67890",
//       role: "User",
//     ),
//     UserModel(
//       fullName: "سارة حسام",
//       email: "ahmed@test.com",
//       phone: "777777777",
//       username: "ahmed",
//       password: "12345",
//       role: "Admin",
//     ),
//     UserModel(
//       fullName: "منى علي",
//       email: "mona@test.com",
//       phone: "733333333",
//       username: "mona",
//       password: "67890",
//       role: "User",
//     ),
//     UserModel(
//       fullName: " علي",
//       email: "mona@test.com",
//       phone: "733333333",
//       username: "mona",
//       password: "67890",
//       role: "User",
//     ),
//   ];
//
//   void addUser(UserModel user) {
//     setState(() {
//       users.add(user);
//     });
//   }
//
//   void editUser(int index, UserModel updatedUser) {
//     setState(() {
//       users[index] = updatedUser;
//     });
//   }
//
//   void deleteUser(int index) {
//     setState(() {
//       users.removeAt(index);
//     });
//   }
//
//   void _showUserDialog({UserModel? user, int? index}) {
//     final fullNameController = TextEditingController(text: user?.fullName ?? "");
//     final emailController = TextEditingController(text: user?.email ?? "");
//     final phoneController = TextEditingController(text: user?.phone ?? "");
//     final usernameController = TextEditingController(text: user?.username ?? "");
//     final passwordController = TextEditingController(text: user?.password ?? "");
//     String role = user?.role ?? "User";
//     final dbHelper = DatabaseHelper();
//     iinsertUsers() async {
//       String username = usernameController.text.trim();
//       String email = emailController.text.trim();
//       String password = passwordController.text.trim();
//
//       // تحقق إذا الحقول كلها مليانة
//       if(username.isEmpty || email.isEmpty || password.isEmpty){
//         showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             title: Text("خطأ"),
//             content: Text("الرجاء إدخال جميع الحقول"),
//             actions: [
//               TextButton(onPressed: ()=>Navigator.pop(context), child: Text("حسناً"))
//             ],
//           ),
//         );
//         return;
//       }
//
//       // تحقق هل المستخدم موجود مسبقاً
//       bool exists = await dbHelper.checkUserExists(username);
//
//       if(exists){
//         showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             title: Text("خطأ !"),
//             content: Text("اسم المستخدم موجود بالفعل"),
//             actions: [
//               TextButton(onPressed: ()=>Navigator.pop(context), child: Text("موافق"))
//             ],
//           ),
//         );
//       } else {
//         int result = await dbHelper.insertUser(username, email, password);
//         print("Insert result: $result");
//
//         if(result > 0 && mounted){
//           showDialog(
//             context: context,
//             builder: (context) => AlertDialog(
//               title: Text("تم انشاء حساب"),
//               content: Text("تم انشاء مستخدم بنجاح"),
//               actions: [
//                 TextButton(
//                   onPressed: (){
//                     Navigator.pop(context); // يغلق الـ dialog
//                     Navigator.pop(context);
//                   },
//                   child: Text("موافق"),
//                 )
//               ],
//             ),
//           );
//         }
//       }
//     }
//
//
//
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text(user == null ? "إضافة مستخدم جديد" : "تعديل مستخدم"),
//           content: SingleChildScrollView(
//             child: Column(
//               children: [
//                 TextField(
//                   controller: fullNameController,
//                   decoration: const InputDecoration(labelText: "الاسم الكامل"),
//                 ),
//                 TextField(
//                   controller: emailController,
//                   decoration: const InputDecoration(labelText: "البريد الإلكتروني"),
//                 ),
//                 TextField(
//                   controller: phoneController,
//                   decoration: const InputDecoration(labelText: "رقم الهاتف"),
//                 ),
//                 TextField(
//                   controller: usernameController,
//                   decoration: const InputDecoration(labelText: "اسم المستخدم"),
//                 ),
//                 TextField(
//                   controller: passwordController,
//                   obscureText: true,
//                   decoration: const InputDecoration(labelText: "كلمة المرور"),
//                 ),
//                 DropdownButton<String>(
//                   value: role,
//                   items: ["User", "Admin"]
//                       .map((r) => DropdownMenuItem(value: r, child: Text(r)))
//                       .toList(),
//                   onChanged: (val) {
//                     if (val != null) {
//                       setState(() {
//                         role = val;
//                       });
//                     }
//                   },
//                 ),
//               ],
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 iinsertUsers();
//               },
//               child: const Text("حفظ"),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: appbackground(
//         child: ListView.builder(
//           itemCount: users.length,
//           itemBuilder: (context, index) {
//             final u = users[index];
//             return Card(
//               child: ListTile(
//                 title: Text(u.fullName),
//                 subtitle: Text("${u.email} | ${u.role}"),
//                 trailing: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.edit, color: Colors.brown),
//                       onPressed: () => _showUserDialog(user: u, index: index),
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.delete, color: Colors.grey),
//                       onPressed: () => deleteUser(index),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.brown,
//         child: const Icon(Icons.add,color: Color(0xFFD4AF37),),
//         onPressed: () => _showUserDialog(),
//       ),
//     );
//   }
// }
//
//
//

import 'package:flutter/material.dart';
import 'user_model.dart';
import 'database_helper.dart';
import 'main.dart';

class ManageUsersPage extends StatefulWidget {
  const ManageUsersPage({super.key});

  @override
  State<ManageUsersPage> createState() => _ManageUsersPageState();
}

class _ManageUsersPageState extends State<ManageUsersPage> {
  final dbHelper = DatabaseHelper();
  List<UserModel> users = [];

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    final data = await dbHelper.getAllUsers();
    setState(() {
      users = data.map((u) => UserModel.fromMap(u)).toList();
    });
  }

  Future<void> _deleteUser(int id) async {
    await dbHelper.deleteUser(id);
    _loadUsers(); // إعادة تحميل البيانات بعد الحذف
  }

  void _showUserDialog({UserModel? user}) {
    final fullNameController = TextEditingController(text: user?.fullName ?? "");
    final emailController = TextEditingController(text: user?.email ?? "");
    final usernameController = TextEditingController(text: user?.username ?? "");
    final passwordController = TextEditingController(text: user?.password ?? "");
    String role = "User"; // الافتراضي

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(user == null ? "إضافة مستخدم جديد" : "تعديل مستخدم"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: fullNameController,
                  decoration: const InputDecoration(labelText: "الاسم الكامل"),
                ),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: "البريد الإلكتروني"),
                ),
                TextField(
                  controller: usernameController,
                  decoration: const InputDecoration(labelText: "اسم المستخدم"),
                ),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "كلمة المرور"),
                ),
                DropdownButton<String>(
                  value: role,
                  items: ["User", "Admin"]
                      .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        role = val;
                      });
                    }
                  },
                ),

              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                String username = usernameController.text.trim();
                String email = emailController.text.trim();
                String password = passwordController.text.trim();
                String fullName = fullNameController.text.trim();

                if (username.isEmpty || email.isEmpty || password.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("الرجاء إدخال جميع الحقول")));
                  return;
                }

                if (user == null) {
                  // إضافة مستخدم جديد
                  bool exists = await dbHelper.checkUserExists(username);
                  if (exists) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("اسم المستخدم موجود بالفعل")));
                    return;
                  }
                  int result = await dbHelper.insertUser(username, email, password);
                  if (result > 0) {
                    await _loadUsers();
                    Navigator.pop(context);
                  }
                } else {
                  // تعديل مستخدم موجود
                  await dbHelper.updateUser(user.id!, {
                    "name": username,
                    "email": email,
                    "password": password,
                  });
                  await _loadUsers();
                  Navigator.pop(context);
                }
              },
              child: const Text("حفظ"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("إدارة المستخدمين"),
        centerTitle: true,
      ),
      body: appbackground(
        child: users.isEmpty
            ? const Center(child: Text("لا يوجد مستخدمين"))
            : ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final u = users[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: ListTile(
                title: Text(u.fullName),
                subtitle: Text("${u.email} | User"), // role افتراضي
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.brown),
                      onPressed: () => _showUserDialog(user: u),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey),
                      onPressed: () => _deleteUser(u.id!),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.brown,
        child: const Icon(
          Icons.add,
          color: Color(0xFFD4AF37),
        ),
        onPressed: () => _showUserDialog(),
      ),
    );
  }
}
