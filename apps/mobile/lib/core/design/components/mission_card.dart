import 'package:flutter/material.dart';
import '../tasq_tokens.dart';

class MissionCard extends StatelessWidget {
  const MissionCard({
    required this.child,
    this.padding = const EdgeInsets.all(TasqSpacing.lg),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(TasqRadius.lg),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0x1FFFFFFF), Color(0x08000000)],
          ),
        ),
        child: child,
      ),
    );
  }
}
