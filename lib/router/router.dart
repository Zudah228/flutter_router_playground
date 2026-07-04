import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';

class UriRouterDelegate extends RouterDelegate<Uri>
    with PopNavigatorRouterDelegateMixin, ChangeNotifier {
  UriRouterDelegate({
    required Uri uri,
    required this.pageBuilder,
    this.onUriChanged,
    GlobalKey<NavigatorState>? navigatorKey,
  }) : _uri = uri,
       _pages = pageBuilder(uri),
       navigatorKey =
           navigatorKey ?? GlobalKey<NavigatorState>(debugLabel: 'root');

  final PageBuilder pageBuilder;
  final ValueChanged<Uri>? onUriChanged;

  @override
  final GlobalKey<NavigatorState> navigatorKey;

  Uri _uri;

  Uri get uri => _uri;
  set uri(Uri value) {
    _uri = value;
    _pages = pageBuilder(value);
    SystemNavigator.routeInformationUpdated(
      uri: value,
    );
    notifyListeners();
  }

  List<Page> _pages;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onDidRemovePage: (page) {
        // TODO: uriを更新する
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

  static void removeHashtag() => setUrlStrategy(PathUrlStrategy());
}

typedef PageBuilder = List<Page> Function(Uri uri);

class UriRouteInformationParser extends RouteInformationParser<Uri> {
  const UriRouteInformationParser();

  @override
  Future<Uri> parseRouteInformation(RouteInformation routeInformation) async {
    return routeInformation.uri;
  }
}
