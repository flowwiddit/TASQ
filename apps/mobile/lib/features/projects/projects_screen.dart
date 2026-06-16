import 'package:flutter/material.dart';
import '../../core/design/components/mission_card.dart';
import '../../core/design/components/screen_frame.dart';
import '../../core/design/components/status_pill.dart';
import '../../core/design/tasq_tokens.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Projects',
      subtitle: 'Repositories, branches, PRs, issues, and code context.',
      children: [
        _ProjectCard(
          name: 'tasq-platform',
          provider: 'GitHub',
          branch: 'main',
          health: 'Healthy',
          color: TasqColors.emerald,
        ),
        const SizedBox(height: TasqSpacing.md),
        _ProjectCard(
          name: 'mobile-review-lab',
          provider: 'GitLab',
          branch: 'develop',
          health: 'Review pending',
          color: TasqColors.amber,
        ),
        const SizedBox(height: TasqSpacing.md),
        MissionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Quick actions', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: TasqSpacing.md),
              Wrap(
                spacing: TasqSpacing.sm,
                runSpacing: TasqSpacing.sm,
                children: [
                  ActionChip(label: const Text('Browse files'), onPressed: () {}),
                  ActionChip(label: const Text('Branch manager'), onPressed: () {}),
                  ActionChip(label: const Text('Pull requests'), onPressed: () {}),
                  ActionChip(label: const Text('Issues'), onPressed: () {}),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.name,
    required this.provider,
    required this.branch,
    required this.health,
    required this.color,
  });

  final String name;
  final String provider;
  final String branch;
  final String health;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return MissionCard(
      child: Row(
        children: [
          const Icon(Icons.folder_special, color: TasqColors.champagne),
          const SizedBox(width: TasqSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: Theme.of(context).textTheme.titleMedium),
                Text('$provider / $branch', style: const TextStyle(fontFamily: 'JetBrains Mono', color: TasqColors.slate)),
              ],
            ),
          ),
          StatusPill(label: health, color: color),
        ],
      ),
    );
  }
}
