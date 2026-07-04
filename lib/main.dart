import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_router_playground/router/page_builder.dart';
import 'package:flutter_router_playground/router/router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  UriRouterDelegate.removeHashtag();

  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => MainAppState();
}

class MainAppState extends State<MainApp> {
  late final _initialUri = Uri.parse(
    PlatformDispatcher.instance.defaultRouteName,
  );
  late final routerConfig = RouterConfig<Uri>(
    routerDelegate: UriRouterDelegate(
      uri: _initialUri,
      pageBuilder: pageBuilder,
    ),
    backButtonDispatcher: RootBackButtonDispatcher(),
    routeInformationProvider: PlatformRouteInformationProvider(
      initialRouteInformation: RouteInformation(uri: _initialUri),
    ),
    routeInformationParser: UriRouteInformationParser(),
  );

  UriRouterDelegate get routerDelegate =>
      routerConfig.routerDelegate as UriRouterDelegate;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: routerConfig);
  }
}
