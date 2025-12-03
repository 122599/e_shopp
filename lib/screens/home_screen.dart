import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_shop/providers/theme_provider.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('E-Shop'),
        actions: [
          Switch(
            value: themeProvider.darkTheme,
            onChanged: (value) {
              themeProvider.setDarkTheme(value);
            },
          ),
        ],
      ),
      body: Center(child: Text('Welcome to E-Shop!')),
    );
  }
}
