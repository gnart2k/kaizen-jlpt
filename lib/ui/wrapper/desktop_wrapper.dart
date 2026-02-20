import 'package:flutter/widgets.dart';

class DesktopBodyWrapper extends StatelessWidget {
  final Widget child;

  const DesktopBodyWrapper({
    super.key,
    required this.child,
  });

  static const double sidebarWidth = 80;

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.sizeOf(context).shortestSide >= 768;

    if (!isLargeScreen) return child;

    return Padding(
      padding: const EdgeInsets.only(left: sidebarWidth),
      child: child,
    );
  }
}
