import 'package:flutter/material.dart';
import '../../core/design/components/mission_card.dart';
import '../../core/design/components/screen_frame.dart';
import '../../core/design/components/status_pill.dart';
import '../../core/design/tasq_tokens.dart';

class DeploymentsScreen extends StatelessWidget {
  const DeploymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Deployments',
      subtitle: 'Ship, monitor, alert, and roll back from mobile.',
      children: [
        _DeploymentCard(
          service: 'api.tasq.com',
          provider: 'AWS',
          environment: 'Production',
          status: 'Stable',
          statusColor: TasqColors.emerald,
        ),
        const SizedBox(height: TasqSpacing.md),
        _DeploymentCard(
          service: 'mobile-preview',
          provider: 'Vercel',
          environment: 'Preview',
          status: 'Deploying',
          statusColor: TasqColors.amber,
        ),
        const SizedBox(height: TasqSpacing.md),
        MissionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Release timeline', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: TasqSpacing.md),
              const _TimelineRow(label: 'Tests passed', time: '2m ago', icon: Icons.check_circle),
              const _TimelineRow(label: 'Canary promoted', time: '8m ago', icon: Icons.trending_up),
              const _TimelineRow(label: 'Rollback point created', time: '10m ago', icon: Icons.history),
            ],
          ),
        ),
      ],
    );
  }
}

class _DeploymentCard extends StatelessWidget {
  const _DeploymentCard({
    required this.service,
    required this.provider,
    required this.environment,
    required this.status,
    required this.statusColor,
  });

  final String service;
  final String provider;
  final String environment;
  final String status;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return MissionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(service, style: Theme.of(context).textTheme.titleLarge)),
              StatusPill(label: status, color: statusColor),
            ],
          ),
          const SizedBox(height: TasqSpacing.sm),
          Text('$provider / $environment', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: TasqColors.slate)),
          const SizedBox(height: TasqSpacing.md),
          Row(
            children: [
              OutlinedButton(onPressed: () {}, child: const Text('Logs')),
              const SizedBox(width: TasqSpacing.sm),
              FilledButton.tonal(onPressed: () {}, child: const Text('Rollback')),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.label, required this.time, required this.icon});

  final String label;
  final String time;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: TasqSpacing.md),
      child: Row(
        children: [
          Icon(icon, color: TasqColors.champagne, size: 20),
          const SizedBox(width: TasqSpacing.md),
          Expanded(child: Text(label)),
          Text(time, style: const TextStyle(color: TasqColors.slate)),
        ],
      ),
    );
  }
}
