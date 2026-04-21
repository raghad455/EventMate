import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    fontFamily: "PlaypenSansArabic-VariableFont_wght",
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: const Color(0xFFD4AF37), // ذهبي
      secondary: const Color(0xFF000000), // أسود
    ),
    primaryColor: const Color(0xFF3E2723),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 30,
        color: Color(0xFFD4AF37),
        fontFamily: "PlaypenSansArabic-VariableFont_wght",

      ),
  ),
    textTheme: const TextTheme(
    headlineLarge: TextStyle(
    fontSize: 35,
    fontWeight: FontWeight.bold,
    color: Color(0xFFFFD700), // ذهبي فاتح
    shadows: [
      Shadow(
        blurRadius: 8,
        color: Colors.black87,
        offset: Offset(2, 2),
      )
    ],
  ),bodyMedium: TextStyle(
      fontSize: 16,
      color: Colors.black,
    ),
  ),

  elevatedButtonTheme:  ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFD4AF37), // ذهبي
      foregroundColor: Colors.black, // نص أسود
  shape: RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(25),
  ),
  padding: const EdgeInsets.symmetric(
  horizontal: 40,
  vertical: 15,
  ),
  )),
    switchTheme: SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith((states) {
        // الدائرة ذهبية دائما
        return  Color(0xFFFFD700);// ذهبي فاتح

      }),
      trackColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return  Color(0xFFFFD700).withOpacity(0.5); // مسار التشغيل
        }
        return Colors.grey.shade400; // مسار الإيقاف
      }),
    ),
  );



  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.deepPurple,
    fontFamily: "PlaypenSansArabic-VariableFont_wght",
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      centerTitle: true,

      foregroundColor: Colors.white,
    ),
  );
}
