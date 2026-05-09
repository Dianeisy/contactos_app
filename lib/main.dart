import 'package:flutter/material.dart';
import 'package:contactos_app/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'SQLite CRUD',

      home: const HomeScreen(),
    );
  }
}