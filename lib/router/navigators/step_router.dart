import 'package:flutter/material.dart';

class StepNavigator<T> extends StatefulWidget {
  const StepNavigator({super.key, required this.builder, required this.steps});

  final List<T> steps;
  final Widget Function(BuildContext context, T step) builder;

  @override
  State<StepNavigator> createState() => _StepNavigatorState();
}

class _StepNavigatorState extends State<StepNavigator> {
  @override
  Widget build(BuildContext context) {
    return Navigator(
      onDidRemovePage: (page) {},
      pages: widget.steps
          .map((step) => MaterialPage(child: widget.builder(context, step)))
          .toList(),
    );
  }
}
