import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ui_assessment/screens/home.dart';
import 'package:ui_assessment/constants/colors.dart';

void main() {
  runApp(const CosmicApp());
}

class CosmicApp extends StatelessWidget {
  const CosmicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UI Assessment',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        fontFamily: GoogleFonts.outfit().fontFamily,
        scaffoldBackgroundColor: AppColors.backgroundTop,
      ),
      home: const HomePage(),
    );
  }
}
