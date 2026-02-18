import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  static const THEMESTATUS = "THEME STATUS";
  bool _darkTheme = false;
  bool get darkTheme => _darkTheme;
  bool get getisDarkTheme => _darkTheme;

  ThemeProvider();

  Future<void> init() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _darkTheme = prefs.getBool(THEMESTATUS) ?? false;
    notifyListeners();
  }

  ThemeData get lightTheme {
    return ThemeData(
      primarySwatch: Colors.blue,
      brightness: Brightness.light,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
      ),
      // Add more customizations as needed
    );
  }

  ThemeData get darkThemeData {
    return ThemeData.dark().copyWith(
      primaryColor: Colors.blue,
      scaffoldBackgroundColor: Colors.black,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
      ),
      // Add more customizations as needed
    );
  }

  ThemeMode get themeMode => _darkTheme ? ThemeMode.dark : ThemeMode.light;

  Future<void> setDarkTheme(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(THEMESTATUS, value);
    _darkTheme = value;
    notifyListeners();
  }

  void toggleTheme() {
    setDarkTheme(!_darkTheme);
  }
}
