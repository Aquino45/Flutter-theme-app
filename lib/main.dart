import 'package:flutter/material.dart';
import 'package:flutter_application_1/ConfigPage.dart';
import 'package:flutter_application_1/presentation/auth/login/login_page.dart';
import 'package:flutter_application_1/presentation/other_pages/home.dart';
import 'package:flutter_application_1/theme/app_theme.dart'; // ⬅️ importa el tema global

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme, // 🌞 tema global claro
      darkTheme: AppTheme.darkTheme, // 🌙 tema global oscuro
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      initialRoute: 'login',
      routes: {
        'login': (context) => LoginPage(
          isDark: isDark,
          onToggleTheme: (v) => setState(() => isDark = v),
        ),
        'home': (context) => HomePage(
          isDark: isDark,
          onToggleTheme: (v) => setState(() => isDark = v),
        ),
        'config': (context) => ConfigPage(
          isDark: isDark,
          onToggleTheme: (v) => setState(() => isDark = v),
        ),
      },
    );
  }
}
