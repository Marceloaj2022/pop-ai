import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:frontend/core/theme.dart';
import 'package:frontend/providers/pop_provider.dart';
import 'package:frontend/screens/landing_page.dart';
import 'package:frontend/screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => PopProvider(),
      child: const PopAiApp(),
    ),
  );
}

class PopAiApp extends StatefulWidget {
  const PopAiApp({Key? key}) : super(key: key);

  @override
  State<PopAiApp> createState() => _PopAiAppState();
}

class _PopAiAppState extends State<PopAiApp> {
  bool _isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    final popProvider = Provider.of<PopProvider>(context);

    return MaterialApp(
      title: 'POP AI',
      debugShowCheckedModeBanner: false,
      themeMode: popProvider.isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: _isLoggedIn 
          ? HomeScreen(onLogout: () => setState(() => _isLoggedIn = false))
          : LandingPage(onStart: () => setState(() => _isLoggedIn = true)),
    );
  }
}
