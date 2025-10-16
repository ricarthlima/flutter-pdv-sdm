import 'package:flutter/widgets.dart';

class IconedWidget extends StatelessWidget {
  final Icon icon;
  final Widget child;
  const IconedWidget({super.key, required this.icon, required this.child});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8,
      children: [
        icon,
        Flexible(child: child),
      ],
    );
  }
}
