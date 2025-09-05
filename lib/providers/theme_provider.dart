import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color d_green = Color(0xFF00A651);
const Color d_blue = Color.fromARGB(255, 59, 194, 138);

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  static const String _themeKey = 'theme_mode';

  bool get isDarkMode => _isDarkMode;

  ThemeProvider() {
    _loadTheme();
  }

  void _loadTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool(_themeKey) ?? false;
    notifyListeners();
  }

  void toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, _isDarkMode);
    notifyListeners();
  }

  ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primarySwatch: MaterialColor(d_green.value, {
        50: d_green.withOpacity(0.1),
        100: d_green.withOpacity(0.2),
        200: d_green.withOpacity(0.3),
        300: d_green.withOpacity(0.4),
        400: d_green.withOpacity(0.5),
        500: d_green,
        600: d_green.withOpacity(0.7),
        700: d_green.withOpacity(0.8),
        800: d_green.withOpacity(0.9),
        900: d_green,
      }),
      primaryColor: d_green,
      colorScheme: ColorScheme.fromSeed(
        seedColor: d_green,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: d_blue,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      textTheme: GoogleFonts.poppinsTextTheme(
        ThemeData.light().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold),
        displayMedium: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold),
        displaySmall: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
        headlineLarge: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600),
        headlineMedium: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
        headlineSmall: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
        titleLarge: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
        titleMedium: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
        titleSmall: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
        bodyLarge: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.normal),
        bodyMedium: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.normal),
        bodySmall: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.normal),
        labelLarge: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
        labelMedium: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
        labelSmall: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w500),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: d_green,
          foregroundColor: Colors.white,
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        labelStyle: GoogleFonts.poppins(color: d_green),
        hintStyle: GoogleFonts.poppins(color: Colors.grey.shade600),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primarySwatch: MaterialColor(d_green.value, {
        50: d_green.withOpacity(0.1),
        100: d_green.withOpacity(0.2),
        200: d_green.withOpacity(0.3),
        300: d_green.withOpacity(0.4),
        400: d_green.withOpacity(0.5),
        500: d_green,
        600: d_green.withOpacity(0.7),
        700: d_green.withOpacity(0.8),
        800: d_green.withOpacity(0.9),
        900: d_green,
      }),
      primaryColor: d_green,
      colorScheme: ColorScheme.fromSeed(
        seedColor: d_green,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: Color(0xFF121212),
      appBarTheme: AppBarTheme(
        backgroundColor: Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      textTheme: GoogleFonts.poppinsTextTheme(
        ThemeData.dark().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
        displayMedium: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
        displaySmall: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
        headlineLarge: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
        headlineMedium: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
        headlineSmall: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
        titleLarge: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
        titleMedium: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
        titleSmall: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white),
        bodyLarge: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.normal, color: Colors.white70),
        bodyMedium: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.normal, color: Colors.white70),
        bodySmall: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.normal, color: Colors.white70),
        labelLarge: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
        labelMedium: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white),
        labelSmall: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.white),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: d_green,
          foregroundColor: Colors.white,
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        labelStyle: GoogleFonts.poppins(color: d_green),
        hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  ThemeData get currentTheme => _isDarkMode ? darkTheme : lightTheme;
}
