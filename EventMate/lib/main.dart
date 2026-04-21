import 'package:easy_splash_screen/easy_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'login.dart';
import 'app_theme.dart';
import 'theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,        // الثيم الخفيف أو الداكن حسب الاختيار
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const SplashPage(),
    );
  }
}

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return EasySplashScreen(
      logo: Image.asset("images/EventSys.png"),
      title: const Text(
        "Event Management System",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Color(0xFFFFD700),
          shadows: [
            Shadow(blurRadius: 8, color: Colors.black87, offset: Offset(2, 2))
          ],
        ),
      ),
      backgroundColor: Colors.black,
      gradientBackground: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xff3e2723),
          Color(0xffd4af37),
          Color(0xff000000),
        ],
      ),
      showLoader: true,
      loadingText: const Text(
        "Loading...",
        style: TextStyle(fontSize: 16, color: Colors.white),
      ),
      navigator: login(),
      durationInSeconds: 5,
    );
  }
}
class appbackground extends StatelessWidget {
  final Widget child;
  const appbackground({super.key, required this.child});


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors:[
                Color(0xFF3E2723), // بني غامق
                Color(0xFFD4AF37), // ذهبي
                Color(0xFF000000),
              ] )
      ),
      child: child,
    );
  }
}