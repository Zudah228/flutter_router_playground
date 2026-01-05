import 'package:flutter/material.dart';
import 'package:flutter_router_playground/main.dart';

import '../../router/page_builder.dart';

class BookRegisterPage extends StatefulWidget {
  const BookRegisterPage({super.key});

  static const String name = 'new-book';
  static const String path = 'new';

  static Page page() {
    return defaultPageBuilder(name: name, child: BookRegisterPage());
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
      bottomNavigationBar: BottomAppBar(
        child: FilledButton(
          onPressed: () {
            context
                .findAncestorStateOfType<MainAppState>()!
                .routerDelegate
                .setNewRoutePath(Uri.parse('books/999'));
          },
          child: Text('Save'),
        ),
      ),
    );
  }
}
