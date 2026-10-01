import 'package:flutter/material.dart';

class SharedModuleContainer extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const SharedModuleContainer({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          ...children,
        ],
      ),
    );
  }
}
