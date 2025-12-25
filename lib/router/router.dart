import 'package:flutter/material.dart';

class FrostRouterDelegate extends RouterDelegate<Uri>
    with PopNavigatorRouterDelegateMixin, ChangeNotifier {
  FrostRouterDelegate({required Uri uri, required this.pageBuilder})
    : _uri = uri,
      _pages = pageBuilder(uri);

  Uri _uri;

  Uri get uri => _uri;
  set uri(Uri value) {
    _uri = value;
    _pages = pageBuilder(value);
    notifyListeners();
  }

  final PageBuilder pageBuilder;

  List<Page> _pages;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onDidRemovePage: (page) {
        _pages.remove(page);
      },
      pages: _pages,
    );
  }

  @override
  Future<void> setNewRoutePath(Uri configuration) async {
    uri = configuration;

    notifyListeners();
  }

  @override
  GlobalKey<NavigatorState> get navigatorKey =>
      GlobalKey<NavigatorState>(debugLabel: 'root');
}

typedef PageBuilder = List<Page> Function(Uri uri);
