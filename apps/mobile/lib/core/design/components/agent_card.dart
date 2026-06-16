import 'package:flutter/material.dart';
import '../tasq_tokens.dart';
import 'mission_card.dart';
import 'status_pill.dart';

class AgentCard extends StatelessWidget {
  const AgentCard({
    required this.name,
    required this.task,
    required this.branch,
    required this.progress,
    required this.status,
    required this.runtime,
    super.key,
  });

  final String name;
  final String task;
  final String branch;
  final double progress;
  final String status;
  final String runtime;

  @override
  Widget build(BuildContext context) {
    return MissionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: TasqColors.champagne.withValues(alpha: 0.18),
                child: Text(name.substring(0, 1)),
              ),
              const SizedBox(width: TasqSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: Theme.of(context).textTheme.titleMedium),
                    Text(task, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: TasqColors.slate)),
                  ],
                ),
              ),
              StatusPill(label: status, color: TasqColors.emerald),
            ],
          ),
          const SizedBox(height: TasqSpacing.lg),
          LinearProgressIndicator(
            value: progress,
            color: TasqColors.champagne,
            backgroundColor: TasqColors.border,
          ),
          const SizedBox(height: TasqSpacing.md),
          Row(
            children: [
              Expanded(child: Text(branch, style: const TextStyle(fontFamily: 'JetBrains Mono', color: TasqColors.slate))),
              Text(runtime, style: const TextStyle(color: TasqColors.slate)),
            ],
          ),
        ],
      ),
    );
  }
}
