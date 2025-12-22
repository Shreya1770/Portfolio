import 'package:flutter/material.dart';
// These imports MUST match the paths in your project

import 'package:portfolio/colortheme.dart';
import 'package:portfolio/screens/dashboard.dart';
import 'package:portfolio/screens/Profile_Page.dart';
import 'package:portfolio/screens/favouritefood_page.dart';
import 'package:portfolio/screens/hobbies_page.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkTheme = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/ProfilePage':(context)=> ProfilePage(),
        '/HobbiesPage':(context)=> HobbiesPage(),
        '/food':(context)=>food(),
      },
      title: 'Portfolio App',
      
      // Accessing the static themes from colortheme.dart
      theme: MyTheme.lightTheme,
      darkTheme: MyTheme.darkTheme,
      themeMode: isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      
      // Creating the Home widget instance (NO 'const' HERE)
      home: Dashboard(
        // Passing the function to toggle the theme
        onThemeToggle: () {
          setState(() {
            isDarkTheme = !isDarkTheme;
          });
        },
      ),
    
    );
  }
}