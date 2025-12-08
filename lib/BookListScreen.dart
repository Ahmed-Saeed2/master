import 'package:flutter/material.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  List<Book> books = [
    Book(
      'Flutter for Beginners',
      'John Doe',
      'A comprehensive guide to Flutter.',
      Icons.menu_book_sharp,
    ),
    Book(
      'Advanced Flutter',
      'Jane Smith',
      'Deep dive into Flutter and Dart.',
      Icons.menu_book_sharp,
    ),
    Book(
      'Mobile UI Design',
      'Tom Brown',
      'Principles of designing mobile UIs.',
      Icons.menu_book_sharp,
    ),
    Book(
      'Programming Patterns',
      'Alice White',
      'A book on popular programming patterns.',
      Icons.menu_book_sharp,
    ),
  ];

  List<Book> displayedBooks = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    displayedBooks = books;
    _searchController.addListener(_filterBooks);
  }

  void _filterBooks() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      displayedBooks = books
          .where((book) => book.title.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search Books',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: displayedBooks.length,
              itemBuilder: (context, index) {
                final book = displayedBooks[index];
                return ListTile(
                  leading: Icon(book.icon),
                  title: Text(book.title),
                  subtitle: Text(book.author),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookDetailsScreen(book: book),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class BookDetailsScreen extends StatelessWidget {
  final Book book;

  const BookDetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              book.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Author: ${book.author}', style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            Text(book.description, style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

class Book {
  final String title;
  final String author;
  final String description;
  final IconData icon;

  Book(this.title, this.author, this.description, this.icon);
}
