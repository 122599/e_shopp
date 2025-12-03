import 'package:flutter/material.dart';
import 'package:e_shop/screens/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:e_shop/providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeProvider = ThemeProvider();
  await themeProvider.init();
  runApp(
    ChangeNotifierProvider(
      create: (_) => themeProvider,
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkThemeData,
            themeMode: themeProvider.themeMode,
            home: HomeScreen(),
          );
        },
      ),
    ),
  );
}
