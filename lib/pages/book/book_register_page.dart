import 'package:flutter/material.dart';

class BookRegisterPage extends StatefulWidget {
  const BookRegisterPage({super.key});

  static const String name = 'new-book';
  static const String path = 'new';

  static Page page() {
    return MaterialPage(child: BookRegisterPage());
  }

  @override
  State<BookRegisterPage> createState() => _BookRegisterPageState();
}

class _BookRegisterPageState extends State<BookRegisterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text('Book Register Page'),
      ),
    );
  }
}
