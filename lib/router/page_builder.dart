import 'package:flutter/material.dart';
import 'package:flutter_router_playground/pages/book/book_details_page.dart';
import 'package:flutter_router_playground/pages/book/book_list_page.dart';
import 'package:flutter_router_playground/pages/book/book_register_page.dart';
import 'package:flutter_router_playground/pages/error/error_page.dart';
import 'package:flutter_router_playground/pages/home/home_page.dart';

// TODO: 関数ではなく、宣言的なクラスを定義
List<Page> pageBuilder(Uri uri) {
  final pathSegments = uri.pathSegments;

  final pages = <Page>[];

  pages.add(HomePage.page());

  if (pathSegments.isEmpty) {
    return pages;
  }

  final initialPathSegment = pathSegments.first;
  final nextPathSegment = pathSegments.elementAtOrNull(1);
  switch (initialPathSegment) {
    case BookListPage.path:
      pages.add(BookListPage.page());

      switch (nextPathSegment) {
        case BookRegisterPage.path:
          pages.add(BookRegisterPage.page());
        case String() when nextPathSegment.isNotEmpty:
          pages.add(BookDetailsPage.page(bookId: nextPathSegment));
      }

    default:
      pages.add(defaultPageBuilder(child: ErrorPage(), name: 'error'));
  }

  return pages;
}

Page defaultPageBuilder({required Widget child, required String name}) {
  return MaterialPage(
    name: name,
    key: ValueKey(name),
    child: child,
  );
}

extension _PageBuilderUtils on List<Page> {
  void match({
    required String segment,
    required Map<String, Page> pages,
    Page Function()? whenNull,
  }) {
    final page = pages[segment] ?? whenNull?.call();

    if (page != null) {
      add(page);
    }
  }
}
