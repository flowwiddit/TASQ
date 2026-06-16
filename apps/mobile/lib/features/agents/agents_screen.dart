import 'package:flutter/material.dart';
import '../../core/design/components/agent_card.dart';
import '../../core/design/components/mission_card.dart';
import '../../core/design/components/screen_frame.dart';
import '../../core/design/tasq_tokens.dart';

class AgentsScreen extends StatelessWidget {
  const AgentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ScreenFrame(
      title: 'Agents',
      subtitle: 'Coordinate specialized AI operators.',
      children: [
        _AgentMetrics(),
        SizedBox(height: TasqSpacing.md),
        AgentCard(
          name: 'Coder Agent',
          task: 'Build mobile diff approvals',
          branch: 'cursor/mobile-review-flow',
          progress: 0.48,
          status: 'Running',
          runtime: '11m',
        ),
        SizedBox(height: TasqSpacing.md),
        AgentCard(
          name: 'Tester Agent',
          task: 'Verify deployment rollback workflow',
          branch: 'cursor/deploy-rollback',
          progress: 0.91,
          status: 'Testing',
          runtime: '27m',
        ),
      ],
    );
  }
}

class _AgentMetrics extends StatelessWidget {
  const _AgentMetrics();

  @override
  Widget build(BuildContext context) {
    return MissionCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          _TinyMetric(label: 'Queued', value: '4'),
          _TinyMetric(label: 'Tokens', value: '1.8M'),
          _TinyMetric(label: 'Cost', value: '$42'),
          _TinyMetric(label: 'p95', value: '31m'),
        ],
      ),
    );
  }
}

class _TinyMetric extends StatelessWidget {
  const _TinyMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: TasqColors.champagne)),
        Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: TasqColors.slate)),
      ],
    );
  }
}
