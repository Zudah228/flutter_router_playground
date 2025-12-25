import 'package:flutter/material.dart';
import 'package:flutter_router_playground/pages/book/book_details_page.dart';
import 'package:flutter_router_playground/pages/book/book_list_page.dart';
import 'package:flutter_router_playground/pages/book/book_register_page.dart';
import 'package:flutter_router_playground/pages/error/error_page.dart';
import 'package:flutter_router_playground/pages/home/home_page.dart';

List<Page> pageBuilder(Uri uri) {
  final pathSegments = uri.pathSegments;

  final pages = <Page>[];

  pages.add(_defaultPage(child: HomePage(), name: 'home'));

  if (pathSegments.isEmpty) {
    return pages;
  }

  final initialPathSegment = pathSegments.first;
  final nextPathSegment = pathSegments.elementAtOrNull(1);
  switch (initialPathSegment) {
    case 'books':
      switch (nextPathSegment) {
        case 'new':
          pages.add(
            _defaultPage(
              child: BookRegisterPage(),
              name: 'new-book',
            ),
          );
        case _:
          pages.add(_defaultPage(child: BookListPage(), name: 'books'));

          if (nextPathSegment case final bookId?) {
            pages.add(
              _defaultPage(
                child: BookDetailsPage(bookId: bookId),
                name: 'book-details',
              ),
            );
          }
      }

    default:
      pages.add(_defaultPage(child: ErrorPage(), name: 'error'));
  }

  return pages;
}

Page _defaultPage({required Widget child, required String name}) {
  return MaterialPage(
    name: name,
    key: ValueKey(name),
    child: child,
  );
}
