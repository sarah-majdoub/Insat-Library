import 'package:flutter/material.dart';
import '../../models/Book/book.dart';

int globalQuantity = 11;

class DetailsScreen extends StatefulWidget {
  final Book book;
  const DetailsScreen({super.key, required this.book});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.book.name)),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          // 1. Image
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(widget.book.image, width: 250),
          ),
          // 2. Description
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              widget.book.description,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),

          // 3. Price
          Center(
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "${widget.book.price.toString()} TND",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // 4. Purchase button
          Center(
            child: SizedBox(
              width: double.infinity, // button takes full width
              child: ElevatedButton.icon(
                icon: const Icon(Icons.shopping_bag),
                label: const Text(
                  "Purchase",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 215, 199, 226),
                  padding: const EdgeInsets.symmetric(vertical: 3),
                ),
                onPressed: () {
                  if (globalQuantity > 0) {
                    setState(() {
                      globalQuantity--;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Purchase successful! Remaining: $globalQuantity",
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Out of stock")),
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
