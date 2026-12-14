import 'package:flutter/material.dart';

class UygulamaTemasi {
  UygulamaTemasi._();
  static const Color birincil = Color(0xFF5B7CF7);
  static const Color ikincil = Color(0xFF7FD1C7);
  static const Color arkaPlan = Color(0xFFF6F7FB);
  static const Color yazi = Color(0xFF1F2430);
  static const Color soluk = Color(0xFF6B7280);
  static const Color cizgi = Color(0xFFE6E8F0);
  static const Color basari = Color(0xFF34C27A);
  static const LinearGradient gradyan = LinearGradient(
    colors: [birincil, ikincil],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static ThemeData get acik {
    final renkler = ColorScheme.fromSeed(
      seedColor: birincil,
      primary: birincil,
      surface: Colors.white,
    );
    final kenarlik = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: cizgi),
    );
    return ThemeData(
      colorScheme: renkler,
      scaffoldBackgroundColor: arkaPlan,
      appBarTheme: const AppBarTheme(
        backgroundColor: arkaPlan,
        foregroundColor: yazi,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: yazi,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: cizgi),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: kenarlik,
        enabledBorder: kenarlik,
        focusedBorder: kenarlik.copyWith(
          borderSide: const BorderSide(color: birincil, width: 1.6),
        ),
        hintStyle: const TextStyle(color: soluk),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        indicatorColor: birincil.withValues(alpha: 0.14),
        elevation: 2,
      ),
      snackBarTheme:
          const SnackBarThemeData(behavior: SnackBarBehavior.floating),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
