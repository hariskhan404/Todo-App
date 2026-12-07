
import 'package:flutter/material.dart';
import 'package:todo_listview_builder/view/login_screen.dart';
// import 'package:todo_listview_builder/view/todo_screen.dart';
// import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      // theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.green)),
      home: LoginScreen(),
    );
  }
}