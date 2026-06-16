import 'package:flutter/material.dart';
import '../../core/design/components/mission_card.dart';
import '../../core/design/components/screen_frame.dart';
import '../../core/design/tasq_tokens.dart';

class TerminalScreen extends StatelessWidget {
  const TerminalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ScreenFrame(
      title: 'Terminal',
      subtitle: 'Live sessions, SSH, build logs, and deployment logs.',
      children: [
        MissionCard(
          child: Text(
            r'''
$ pnpm typecheck
packages/shared typecheck: passed
apps/api typecheck: running

Streaming output from cloud execution node...
''',
            style: TextStyle(
              fontFamily: 'JetBrains Mono',
              color: TasqColors.ice,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}
