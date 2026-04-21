// // import 'package:event_management/home.dart';
// // import 'package:flutter/material.dart';
// // //import 'package:supabase_flutter/supabase_flutter.dart';
// // import 'register.dart';
// // import 'AdminDashboard.dart';
// // import 'home.dart';
// // class login extends StatefulWidget {
// //   const login({super.key});
// //
// //   @override
// //   State<login> createState() => _loginState();
// // }
// //
// // class _loginState extends State<login> {
// //     final _formKey = GlobalKey<FormState>();
// //     final TextEditingController _usernameController = TextEditingController();
// //     final TextEditingController _passwordController = TextEditingController();
// // // void _signUp() async{
// // //     final response=await
// // //     Supabase.instance.client.auth.signUp
// // //         ( email:_usernameController.text,
// // //         password:_passwordController.text);
// // //     if (response.error==null){
// // //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Registration Successful")));
// // //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("error:{ $response.error!.message}")));
// // //
// // //     }
// // //
// // // }
// //     @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //
// // backgroundColor: Color(0xFFD4AF37).withOpacity(0.5),
// // body: Padding(padding: EdgeInsets.all(16),
// // child: Container(
// // // color: Colors.red,
// // width:500,
// // height: 900,
// // margin: EdgeInsets.only(top: 90, bottom: 20),
// // padding: EdgeInsets.all(10),
// // decoration: BoxDecoration(
// //     gradient: LinearGradient(
// //         begin: Alignment.topCenter,
// //         end: Alignment.bottomCenter,
// //         colors: [
// //             Color(0xFF3E2723), // بني غامق
// //             Color(0xFFD4AF37), // ذهبي
// //             Color(0xFF000000), // أسود
// //         ],
// //     ),
// //
// // borderRadius: BorderRadius.circular(25),
// //
// //
// // ),
// //     child: Form(
// //     key: _formKey,
// //     child: Column(
// //     mainAxisAlignment: MainAxisAlignment.center,
// //     children: [
// //
// //     Text("WELCOME", style:  TextStyle(
// //         color: Colors.white,
// //         fontSize: 40,
// //         fontFamily: 'casual',
// //         fontWeight: FontWeight.w300
// //
// //     ),),
// //         Text("To Your Account", style: TextStyle(
// // color: Colors.white,
// // fontSize: 20,
// // fontFamily: 'casual',
// // fontWeight: FontWeight.w300
// // ),),
// //
// //         const SizedBox(height: 40),
// //
// //     // حقل اسم المستخدم
// //     TextFormField(
// //
// //     controller: _usernameController,
// //     style: const TextStyle(color: Colors.black),
// //     decoration: InputDecoration(
// //
// //         suffixIcon: Icon(Icons.person,color: Colors.brown,),
// //         filled: true,
// //     fillColor: Colors.white70,
// //     labelText: 'UserName',
// //     labelStyle: TextStyle( fontSize: 20 , color: Colors.brown
// //     ),
// //
// // floatingLabelStyle: TextStyle(
// // color: Colors.brown,
// // ),
// //     border: OutlineInputBorder(
// //     borderRadius: BorderRadius.circular(25),
// //     borderSide: BorderSide.none,
// //
// //     ),
// //     ),
// //     validator: (value) {
// //     if (value == null || value.isEmpty) {
// //     return 'يرجى إدخال اسم المستخدم';
// //     }
// //     return null;
// //     },
// //     ),
// //     const SizedBox(height: 20),
// //
// //     // حقل كلمة المرور
// //     TextFormField(
// //     controller: _passwordController,
// //     obscureText: true,
// //     style: const TextStyle(color: Colors.black),
// //     decoration: InputDecoration(
// //     filled: true,
// //     fillColor: Colors.white70,
// //     labelText: 'Password',
// //     labelStyle: TextStyle(fontSize: 20,color: Colors.brown),
// //     suffixIcon:  Icon(Icons.lock,color: Colors.brown,),
// //     border: OutlineInputBorder(
// //     borderRadius: BorderRadius.circular(25),
// //     borderSide: BorderSide.none,
// //     ),
// //     ),
// //     validator: (value) {
// //     if (value == null || value.isEmpty) {
// //     return 'يرجى إدخال كلمة المرور';
// //     }
// //     return null;
// //     },
// //     ),
// //     const SizedBox(height: 10),
// //
// //     // زر Login
// //     ElevatedButton(
// //     onPressed: () {
// //         // _signUp();
// //
// //     if (_formKey.currentState!.validate()) {
// //     // إذا البيانات صحيحة، نفذ عملية تسجيل الدخول
// //     ScaffoldMessenger.of(context).showSnackBar(
// //     const SnackBar(content: Text('Logging in...')),
// //     );
// //     };
// //         if(_usernameController.text=="admin"){
// //             Navigator.of(context).pushReplacement(
// //                 MaterialPageRoute(builder: (context)=>AdminDashboard())
// //             );
// //         }else{
// //             Navigator.of(context).pushReplacement(
// //                 MaterialPageRoute(builder: (context)=>home()));
// //         }
// //     },
// //     child:Text("Sign In"),
// //     ),
// //     const SizedBox(height: 10),
// //
// //     // عبارة التسجيل
// //     Row(
// //     mainAxisAlignment: MainAxisAlignment.center,
// //     children: [
// //     const Text(
// //     "Don't have an account ? ",
// //     style: TextStyle(color: Colors.white,fontSize:15),
// //     ),
// //     TextButton(
// //     onPressed: ()
// //     {
// //     Navigator.of(context).pushReplacement(
// //     MaterialPageRoute(builder: (context)=>register())
// //     );
// //     },
// //
// //
// //     child: const Text(
// //     "Sign Up Now",
// //     style: TextStyle(
// //     color: Color(0xFFD4AF37),
// //     fontWeight: FontWeight.bold,fontSize: 15
// //     ),
// //     ),
// //     ),
// //     ],
// //     ),
// //     ],
// //     ),
// //     ),
// //     ),
// //     ),
// //
// //
// //     );
// //   }
// // }
// // //
// // // extension on AuthResponse {
// // //   get error => null;
// // // }
//
// import 'package:event_management/home.dart';
// import 'package:event_management/register.dart';
// import 'package:flutter/material.dart';
// import 'AdminDashboard.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
//
// // تهيئة قاعدة البيانات
// Future<Database> initDatabase() async {
//   String path = join(await getDatabasesPath(), 'app.db');
//   return openDatabase(
//     path,
//     version: 1,
//     onCreate: (db, version) async {
//       // جدول المستخدمين (لو غير موجود)
//       await db.execute('''
//         CREATE TABLE IF NOT EXISTS users(
//           id INTEGER PRIMARY KEY AUTOINCREMENT,
//           name TEXT NOT NULL,
//           email TEXT UNIQUE NOT NULL,
//           password TEXT NOT NULL,
//           role TEXT NOT NULL DEFAULT 'user'
//         )
//       ''');
//     },
//   );
// }
//
// class login extends StatefulWidget {
//   const login({super.key});
//
//   @override
//   State<login> createState() => _loginState();
// }
//
// class _loginState extends State<login> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//
//   // دالة تسجيل الدخول
//   Future<void> loginUser() async {
//     final db = await initDatabase();
//     final result = await db.query(
//       'users',
//       where: 'name = ? AND password = ?',
//       whereArgs: [_usernameController.text, _passwordController.text],
//     );
//
//     if (result.isNotEmpty) {
//       final user = result.first;
//       final role = user['role'].toString();
//
//       if (role == 'admin') {
//         Navigator.of(context as BuildContext).pushReplacement(
//           MaterialPageRoute(builder: (context) => AdminDashboard()),
//         );
//       } else {
//         Navigator.of(context as BuildContext).pushReplacement(
//           MaterialPageRoute(builder: (context) => home()),
//         );
//       }
//     } else {
//       ScaffoldMessenger.of(context as BuildContext).showSnackBar(
//         const SnackBar(content: Text('اسم المستخدم أو كلمة المرور غير صحيحة')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFD4AF37).withOpacity(0.5),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Container(
//           width: 500,
//           height: 900,
//           margin: EdgeInsets.only(top: 90, bottom: 20),
//           padding: EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [
//                 Color(0xFF3E2723),
//                 Color(0xFFD4AF37),
//                 Color(0xFF000000),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(25),
//           ),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "WELCOME",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 40,
//                     fontFamily: 'casual',
//                     fontWeight: FontWeight.w300,
//                   ),
//                 ),
//                 Text(
//                   "To Your Account",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 20,
//                     fontFamily: 'casual',
//                     fontWeight: FontWeight.w300,
//                   ),
//                 ),
//                 const SizedBox(height: 40),
//
//                 // حقل اسم المستخدم
//                 TextFormField(
//                   controller: _usernameController,
//                   style: const TextStyle(color: Colors.black),
//                   decoration: InputDecoration(
//                     suffixIcon: Icon(Icons.person, color: Colors.brown),
//                     filled: true,
//                     fillColor: Colors.white70,
//                     labelText: 'UserName',
//                     labelStyle: TextStyle(fontSize: 20, color: Colors.brown),
//                     floatingLabelStyle: TextStyle(color: Colors.brown),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(25),
//                       borderSide: BorderSide.none,
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'يرجى إدخال اسم المستخدم';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//
//                 // حقل كلمة المرور
//                 TextFormField(
//                   controller: _passwordController,
//                   obscureText: true,
//                   style: const TextStyle(color: Colors.black),
//                   decoration: InputDecoration(
//                     filled: true,
//                     fillColor: Colors.white70,
//                     labelText: 'Password',
//                     labelStyle: TextStyle(fontSize: 20, color: Colors.brown),
//                     suffixIcon: Icon(Icons.lock, color: Colors.brown),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(25),
//                       borderSide: BorderSide.none,
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'يرجى إدخال كلمة المرور';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 10),
//
//                 // زر Login
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       loginUser(); // التحقق من الجدول الموجود مسبقًا
//                     }
//                   },
//                   child: Text("Sign In"),),
//                    SizedBox(height: 10),
// //
//      // عبارة التسجيل
//     Row(
//      mainAxisAlignment: MainAxisAlignment.center,
//    children: [
//      const Text(
//      "Don't have an account ? ",
//      style: TextStyle(color: Colors.white,fontSize:15),
//      ),
//      TextButton(
//      onPressed: ()
//      {
//      Navigator.of(context).pushReplacement(
//      MaterialPageRoute(builder: (context)=>register())
//     );
//      },
//
//
//      child: const Text(
//      "Sign Up Now",
//    style: TextStyle(
//  color: Color(0xFFD4AF37),
//     fontWeight: FontWeight.bold,fontSize: 15
//     ),
//     ),
//                 ),
//               ],
//             ),
//   ]  ),
//         ),
//       )
//     )
//     );
//   }
// }

import 'package:event_management/home.dart';
import 'package:flutter/material.dart';
import 'AdminDashboard.dart';
import 'register.dart';
import 'database_helper.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final dbHelper = DatabaseHelper();

  // دالة تسجيل الدخول باستخدام DatabaseHelper
  Future<void> loginUser() async {
    final user = await dbHelper.getUser(
      _usernameController.text.trim(),
      _passwordController.text.trim(),
    );

    if (user != null) {
      // تحقق من اسم المستخدم فقط
      if (_usernameController.text.trim().toLowerCase() == 'admin') {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => AdminDashboard()),
        );
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => home()),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اسم المستخدم أو كلمة المرور غير صحيحة')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD4AF37).withOpacity(0.5),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Container(
          width: 500,
          height: 900,
          margin: EdgeInsets.only(top: 90, bottom: 20),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF3E2723),
                Color(0xFFD4AF37),
                Color(0xFF000000),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "WELCOME",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontFamily: 'casual',
                    fontWeight: FontWeight.w300,
                  ),
                ),
                Text(
                  "To Your Account",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontFamily: 'casual',
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const SizedBox(height: 40),

                TextFormField(
                  controller: _usernameController,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    suffixIcon: Icon(Icons.person, color: Colors.brown),
                    filled: true,
                    fillColor: Colors.white70,
                    labelText: 'UserName',
                    labelStyle: TextStyle(fontSize: 20, color: Colors.brown),
                    floatingLabelStyle: TextStyle(color: Colors.brown),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال اسم المستخدم';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white70,
                    labelText: 'Password',
                    labelStyle: TextStyle(fontSize: 20, color: Colors.brown),
                    suffixIcon: Icon(Icons.lock, color: Colors.brown),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال كلمة المرور';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      loginUser();
                    }
                  },
                  child: Text("Sign In"),
                ),
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account ? ",
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => register()),
                        );
                      },
                      child: const Text(
                        "Sign Up Now",
                        style: TextStyle(
                            color: Color(0xFFD4AF37),
                            fontWeight: FontWeight.bold,
                            fontSize: 15),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
