import 'package:flutter/material.dart';
import '../../models/Book/book.dart';
import '../../Widgets/library_cell.dart';
import '../../Screens/HomeScreen/details_screen.dart';
class LibraryScreen extends StatelessWidget {
  LibraryScreen({super.key});

  final List<Book> books = [
    Book("Beyond", 60, "assets/beyond.jpg", "Description of Beyond"),
    Book("Harry Potter", 50, "assets/harry.jpg", "Description of Harry Potter"),
    Book("Memory", 30, "assets/memory.jpg", "Description of Memory"),
    Book("Lonely", 30, "assets/lonely.jpg", "Description of Lonely"),
    Book(
      "reallyGood",
      30,
      "assets/reallyGood.webp",
      "Description of reallyGood",
    ),
    Book(
      "City of Orange",
      50,
      "assets/cityOfOrange.jpeg",
      "Description of City of Orange",
    ),
    Book(
      "Charlottes",
      30,
      "assets/charlottes.jpg",
      "Description of Charlottes",
    ),
    Book("Beyond", 60, "assets/beyond.jpg", "Description of Beyond"),
    Book("Lonely", 30, "assets/lonely.jpg", "Description of Lonely"),
    Book(
      "Charlottes",
      30,
      "assets/charlottes.jpg",
      "Description of Charlottes",
    ),
    Book("Lonely", 30, "assets/lonely.jpg", "Description of Lonely"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Library")),
      body: Expanded(
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: books.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsScreen(book: books[index]),
                  ),
                );
              },
              child: LibraryCell(books[index]),
            );
          },
        ),
      ),
    );
  }
}
