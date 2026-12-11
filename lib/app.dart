import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'presentation/home/portfolio_home.dart';

/// Root widget — configures light/dark themes.
///
/// Starts in the visitor's system theme; the header toggle switches between
/// light and dark for the rest of the visit.
class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme(Brightness current) {
    setState(() {
      _themeMode = current == Brightness.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nandu Viswanathan — Senior Software Engineer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: PortfolioHome(onToggleTheme: _toggleTheme),
    );
  }
}
