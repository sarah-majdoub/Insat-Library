import 'package:flutter/material.dart';
import '../../widgets/home_cell.dart';
import '../../models/Book/book.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final books = [
      Book("Beyond", 90, "assets/beyond.jpg"),
      Book("Harry Potter", 50, "assets/harry.jpg"),
      Book("Memory", 30, "assets/memory.jpg"),
      Book("Lonely", 30, "assets/lonely.jpg"),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 33, 107, 235),
        title: const Text(
          "Store INSAT",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(children: books.map((b) => HomeCell(b)).toList()),
    );
  }
}
