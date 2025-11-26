import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MaternityAI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE87C9B),
          primary: const Color(0xFFE87C9B),
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.onestTextTheme(),
      ),
      home: const HomeScreen(),
    );
  }
}
