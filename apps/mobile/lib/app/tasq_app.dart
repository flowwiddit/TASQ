import 'package:flutter/material.dart';
import '../core/design/tasq_theme.dart';
import '../core/navigation/tasq_shell.dart';

class TasqApp extends StatelessWidget {
  const TasqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TASQ',
      debugShowCheckedModeBanner: false,
      theme: TasqTheme.dark(),
      home: const TasqShell(),
    );
  }
}
