import 'package:books_screen/screens/book_screen.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Classwork 5',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BooksScreen(),
    );
  }
}
