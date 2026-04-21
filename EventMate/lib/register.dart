import 'package:event_management/home.dart';
import 'package:event_management/login.dart';
import 'package:flutter/material.dart';
import 'database_helper.dart';
// import 'dd.dart';
import 'home.dart';
class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final dbHelper = DatabaseHelper();
iinsertUsers() async {
  String username = _usernameController.text.trim();
  String email = _emailController.text.trim();
  String password = _passwordController.text.trim();

  // تحقق إذا الحقول كلها مليانة
  if(username.isEmpty || email.isEmpty || password.isEmpty){
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("خطأ"),
        content: Text("الرجاء إدخال جميع الحقول"),
        actions: [
          TextButton(onPressed: ()=>Navigator.pop(context), child: Text("حسناً"))
        ],
      ),
    );
    return;
  }

  // تحقق هل المستخدم موجود مسبقاً
  bool exists = await dbHelper.checkUserExists(username);

  if(exists){
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("خطأ !"),
        content: Text("اسم المستخدم موجود بالفعل"),
        actions: [
          TextButton(onPressed: ()=>Navigator.pop(context), child: Text("موافق"))
        ],
      ),
    );
  } else {
    int result = await dbHelper.insertUser(username, email, password);
    print("Insert result: $result");

    if(result > 0 && mounted){
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("تم انشاء حساب"),
          content: Text("تم انشاء مستخدم بنجاح"),
          actions: [
            TextButton(
              onPressed: (){
                Navigator.pop(context); // يغلق الـ dialog
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context)=>login())
                );
              },
              child: Text("موافق"),
            )
          ],
        ),
      );
    }
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Color(0xFFD4AF37).withOpacity(0.5),
      body: Padding(padding: EdgeInsets.all(3),
        child: Container(
// color: Colors.red,
          width: 400,
          height: 700,
          margin: EdgeInsets.only(top:80,bottom: 30),
          padding: EdgeInsets.all(7),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF3E2723), // بني غامق
                Color(0xFFD4AF37), // ذهبي
                Color(0xFF000000), // أسود
              ],
            ),

            borderRadius: BorderRadius.circular(25),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Register Now", style:  TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontFamily: 'casual',
                    fontWeight: FontWeight.w300

                ),),

                const SizedBox(height:10),
                TextFormField(
                  controller: _nameController,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    suffixIcon: Icon(Icons.account_circle,color: Colors.brown,),
                    filled: true,
                    fillColor: Colors.white70,
                    labelText: 'FullName',
                    labelStyle: TextStyle( fontSize: 20 , color: Colors.brown
                    ),
                    floatingLabelStyle: TextStyle(
                      color: Colors.brown,
                    ),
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
                SizedBox(height: 10,),
                // حقل اسم المستخدم
                TextFormField(

                  controller: _usernameController,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(

                    suffixIcon: Icon(Icons.person,color: Colors.brown,),
                    filled: true,
                    fillColor: Colors.white70,
                    labelText: 'UserName',
                    labelStyle: TextStyle( fontSize: 20 , color: Colors.brown
                    ),

                    floatingLabelStyle: TextStyle(
                      color: Colors.brown,
                    ),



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
                const SizedBox(height: 10),
                TextFormField(
                  controller: _emailController,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(

                    suffixIcon: Icon(Icons.email,color: Colors.brown,),
                    filled: true,
                    fillColor: Colors.white70,
                    labelText: 'Email',
                    labelStyle: TextStyle( fontSize: 20 , color: Colors.brown
                    ),

                    floatingLabelStyle: TextStyle(
                      color: Colors.brown,
                    ),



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
                SizedBox(height: 10,),

                // حقل كلمة المرور
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white70,
                    labelText: 'Password',
                    labelStyle: TextStyle(fontSize: 20,color: Colors.brown),
                    suffixIcon:  Icon(Icons.lock,color: Colors.brown,),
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

                // زر Login
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      iinsertUsers(); // نترك الـ navigation داخل الدالة بعد نجاح التسجيل فقط
                    }
                  },
                  child: Text("Register "),
                ),
                const SizedBox(height: 10),

                // عبارة التسجيل
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Have an account ? ",
                      style: TextStyle(color: Colors.white,fontSize:15),
                    ),
                    TextButton(
                      onPressed: ()
                      {
                        Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (context)=>login())
                        );
                      },


                      child: const Text(
                        "Sign In Now",
                        style: TextStyle(
                            color: Color(0xFFD4AF37),
                            fontWeight: FontWeight.bold,fontSize: 15
                        ),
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
