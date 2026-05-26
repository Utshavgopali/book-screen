import 'package:flutter/material.dart';
import '../models/author.dart';
import '../models/book.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController isbnController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  List<Book> books = [];

  final List<Author> authors = [
    Author(authorName: "J.K. Rowling"),
    Author(authorName: "Dan Brown"),
    Author(authorName: "Paulo Coelho"),
  ];

  Author? selectedAuthor;

  void addBook() {
    if (nameController.text.isEmpty ||
        isbnController.text.isEmpty ||
        priceController.text.isEmpty ||
        selectedAuthor == null) {
      return;
    }

    Book newBook = Book(
      bookName: nameController.text,
      isbnNumber: isbnController.text,
      price: double.parse(priceController.text),
      author: selectedAuthor!,
    );

    setState(() {
      books.add(newBook);
    });

    nameController.clear();
    isbnController.clear();
    priceController.clear();
    selectedAuthor = null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Books Screen")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Book Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: isbnController,
              decoration: const InputDecoration(
                labelText: "ISBN Number",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Price",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<Author>(
              initialValue: selectedAuthor,
              decoration: const InputDecoration(
                labelText: "Select Author",
                border: OutlineInputBorder(),
              ),
              items: authors.map((author) {
                return DropdownMenuItem(
                  value: author,
                  child: Text(author.authorName),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedAuthor = value;
                });
              },
            ),

            const SizedBox(height: 15),

            ElevatedButton(onPressed: addBook, child: const Text("Add Book")),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  Book book = books[index];

                  return Card(
                    child: ListTile(
                      title: Text(book.bookName),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("ISBN: ${book.isbnNumber}"),
                          Text("Price: ${book.price}"),
                          Text("Author: ${book.author.authorName}"),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
