import 'package:flutter/material.dart';

class NamedWidget extends StatelessWidget {
  final String title;
  final Widget child;
  const NamedWidget({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.labelLarge),
        child,
      ],
    );
  }
}
