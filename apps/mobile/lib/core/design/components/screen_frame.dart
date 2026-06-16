import 'package:flutter/material.dart';
import '../tasq_tokens.dart';

class ScreenFrame extends StatelessWidget {
  const ScreenFrame({
    required this.title,
    required this.subtitle,
    required this.children,
    super.key,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: ValueKey(title),
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.2,
          colors: [Color(0x332F3140), TasqColors.obsidian],
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(TasqSpacing.lg, TasqSpacing.lg, TasqSpacing.lg, 120),
          children: [
            Text(title, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: TasqSpacing.xs),
            Text(subtitle, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: TasqColors.slate)),
            const SizedBox(height: TasqSpacing.xl),
            ...children,
          ],
        ),
      ),
    );
  }
}
