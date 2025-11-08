import 'package:flutter/material.dart';

class AppTheme {
  static const primary = Color(0xFF8B5CF6);     // Roxo principal
  static const secondary = Color(0xFFC4B5FD);   // Lilás claro
  static const background = Color(0xFFF5F3FF);  // Lavanda suave
  static const textMain = Color(0xFF1F1F1F);    // Texto principal
  static const textSub = Color(0xFF4B5563);     // Texto secundário

  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          secondary: secondary,
          background: background,
          onPrimary: Colors.white,
          onBackground: textMain,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        tabBarTheme: TabBarThemeData(
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: const BoxDecoration(
            color: primary,
            borderRadius: BorderRadius.all(Radius.circular(24)),
          ),
          labelColor: Colors.white,
          unselectedLabelColor: const Color(0xFFA78BFA),
          labelStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
        cardTheme: CardThemeData(
          elevation: 1,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFFE9E5FF)),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
      );
}
