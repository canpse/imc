import 'package:flutter/material.dart';
import 'package:historiaemagia/providers/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/splash_screen.dart'; 

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final bool isDark = prefs.getBool(ThemeProvider.themePrefsKey) ?? false;
  runApp(ChangeNotifierProvider(
      create: (context) => ThemeProvider(initialIsDark: isDark),
      child: const MyApp(),
    ),);
}

class MyApp extends StatelessWidget {
  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Calculadora IMC',

          themeMode: themeProvider.themeMode,

          theme: ThemeData(
            primarySwatch: Colors.blue,
            visualDensity: VisualDensity.adaptivePlatformDensity,
            brightness: Brightness.light,
          ),

          darkTheme: ThemeData(
            primarySwatch: Colors.blue,
            visualDensity: VisualDensity.adaptivePlatformDensity,
            brightness: Brightness.dark,
          ),

          home: const SplashScreen(),
        );
      },
    );
  }
}