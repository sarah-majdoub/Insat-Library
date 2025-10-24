import 'package:flutter/material.dart';
import '../models/Book/book.dart';

class HomeCell extends StatelessWidget {
  final Book book;
  const HomeCell(this.book, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.all(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(book.image, width: 100),
            ),
            const SizedBox(height: 8),
            Text(
              book.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text("\$${book.price.toString()}"),
          ],
        ),
      ),
    );
  }
}
