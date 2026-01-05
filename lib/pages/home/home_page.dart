import 'package:flutter/material.dart';
import 'package:flutter_router_playground/main.dart';
import 'package:flutter_router_playground/router/page_builder.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const name = 'home';

  static Page page() {
    return defaultPageBuilder(child: HomePage(), name: name);
  }

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.book),
            title: Text('Book'),
            onTap: () {
              context
                  .findAncestorStateOfType<MainAppState>()!
                  .routerDelegate
                  .setInitialRoutePath(Uri.parse('/books'));
            },
          ),
        ],
      ),
    );
  }
}
