import 'package:flutter/material.dart';
import 'package:my_library/Screens/HomeScreen/library_screen.dart';
// import 'package:my_library/Screens/HomeScreen/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Store INSAT',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LibraryScreen(),
    );
  }
}
