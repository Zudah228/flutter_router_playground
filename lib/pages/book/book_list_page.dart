import 'package:flutter/material.dart';
import 'package:flutter_router_playground/main.dart';

class BookListPage extends StatefulWidget {
  const BookListPage({super.key});

  static const String name = 'books';
  static const String path = 'books';

  @override
  State<BookListPage> createState() => _BookListPageState();
}

class _BookListPageState extends State<BookListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text('Book List Page'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context
              .findAncestorStateOfType<MainAppState>()!
              .routerDelegate
              .setInitialRoutePath(Uri.parse('books/new'));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
