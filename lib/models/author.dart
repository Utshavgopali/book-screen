import 'package:uuid/uuid.dart';

class Author {
  final String authorId;
  final String authorName;

  Author({String? authorId, required this.authorName})
    : authorId = authorId ?? const Uuid().v4();
}
