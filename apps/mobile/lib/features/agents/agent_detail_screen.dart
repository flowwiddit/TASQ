import 'package:flutter/material.dart';
import '../../core/design/components/mission_card.dart';
import '../../core/design/components/screen_frame.dart';
import '../../core/design/tasq_tokens.dart';

class AgentDetailScreen extends StatelessWidget {
  const AgentDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Coder Agent',
      subtitle: 'Reasoning, tools, files, terminal, git, and review trail.',
      children: [
        const _ControlRail(),
        const SizedBox(height: TasqSpacing.md),
        ...['Context retrieval', 'Edited billing.service.ts', 'Ran pnpm typecheck', 'Prepared diff preview'].map(
          (step) => Padding(
            padding: const EdgeInsets.only(bottom: TasqSpacing.md),
            child: MissionCard(
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: TasqColors.champagne),
                  const SizedBox(width: TasqSpacing.md),
                  Expanded(child: Text(step)),
                  const Icon(Icons.chevron_right, color: TasqColors.slate),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ControlRail extends StatelessWidget {
  const _ControlRail();

  @override
  Widget build(BuildContext context) {
    return MissionCard(
      child: Wrap(
        spacing: TasqSpacing.sm,
        runSpacing: TasqSpacing.sm,
        children: ['Pause', 'Resume', 'Stop', 'Retry', 'Duplicate', 'Fork', 'Reassign']
            .map((label) => ActionChip(label: Text(label), onPressed: () {}))
            .toList(),
      ),
    );
  }
}
