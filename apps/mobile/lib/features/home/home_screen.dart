import 'package:flutter/material.dart';
import '../../core/design/components/agent_card.dart';
import '../../core/design/components/mission_card.dart';
import '../../core/design/components/screen_frame.dart';
import '../../core/design/components/status_pill.dart';
import '../../core/design/tasq_tokens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Mission Control',
      subtitle: 'Command tasks, govern agents, deploy results.',
      children: [
        MissionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text('Today', style: Theme.of(context).textTheme.titleLarge)),
                  const StatusPill(label: 'All systems nominal', color: TasqColors.emerald),
                ],
              ),
              const SizedBox(height: TasqSpacing.lg),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _Metric(label: 'Active agents', value: '8'),
                  _Metric(label: 'Reviews', value: '3'),
                  _Metric(label: 'Deploys', value: '2'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: TasqSpacing.md),
        const AgentCard(
          name: 'Planner Agent',
          task: 'Refactor billing usage ledger',
          branch: 'cursor/billing-ledger',
          progress: 0.72,
          status: 'Running',
          runtime: '18m',
        ),
        const SizedBox(height: TasqSpacing.md),
        MissionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Pending review', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: TasqSpacing.sm),
              const Text('Security Agent found one privileged deploy path requiring approval.'),
              const SizedBox(height: TasqSpacing.md),
              Row(
                children: [
                  OutlinedButton(onPressed: () {}, child: const Text('Inspect')),
                  const SizedBox(width: TasqSpacing.sm),
                  FilledButton(onPressed: () {}, child: const Text('Approve')),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: TasqSpacing.md),
        MissionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('AI recommendation', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: TasqSpacing.sm),
              const Text('Create a maintenance TASQ to update stale dependencies in mobile and runtime workspaces.'),
            ],
          ),
        ),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: TasqColors.champagne)),
        Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: TasqColors.slate)),
      ],
    );
  }
}
