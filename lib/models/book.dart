import 'package:uuid/uuid.dart';
import 'author.dart';

class Book {
  final String bookId;
  final String bookName;
  final String isbnNumber;
  final double price;
  final Author author;

  Book({
    String? bookId,
    required this.bookName,
    required this.isbnNumber,
    required this.price,
    required this.author,
  }) : bookId = bookId ?? const Uuid().v4();
}
