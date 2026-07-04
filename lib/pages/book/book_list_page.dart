import 'package:flutter/material.dart';
import 'package:flutter_router_playground/main.dart';

import '../../router/page_builder.dart';

class BookListPage extends StatefulWidget {
  const BookListPage({super.key});

  static const String name = 'books';
  static const String path = 'books';

  static Page page() {
    return defaultPageBuilder(
      name: name,
      child: const BookListPage(),
    );
  }

  @override
  State<BookListPage> createState() => _BookListPageState();
}

class _BookListPageState extends State<BookListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book List')),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text('Book Item #$index'),
              onTap: () {
                context
                    .findAncestorStateOfType<MainAppState>()!
                    .routerDelegate
                    .setInitialRoutePath(Uri.parse('/books/$index'));
              },
            ),
          );
        },
        separatorBuilder: (_, _) => SizedBox(height: 16),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context
              .findAncestorStateOfType<MainAppState>()!
              .routerDelegate
              .setNewRoutePath(Uri.parse('/books/new'));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
