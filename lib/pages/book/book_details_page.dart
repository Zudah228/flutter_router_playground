import 'package:flutter/material.dart';

import '../../router/page_builder.dart';

class BookDetailsPage extends StatefulWidget {
  const BookDetailsPage({super.key, required this.bookId});

  final String bookId;
  static const String name = 'book-details';

  static Page page({required String bookId}) {
    return defaultPageBuilder(
      name: name,
      child: BookDetailsPage(bookId: bookId),
    );
  }

  @override
  State<BookDetailsPage> createState() => _BookDetailsPageState();
}

class _BookDetailsPageState extends State<BookDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final colorScheme = themeData.colorScheme;
    final textTheme = themeData.textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('Book Details')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  height: 300,
                  width: 200,
                  color: Colors.grey.shade200,
                  child: Center(child: FlutterLogo()),
                ),
                SizedBox(width: 24),
                Text(
                  'Book ID: ${widget.bookId}',
                  style: textTheme.headlineMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
