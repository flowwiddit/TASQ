import 'package:flutter/material.dart';
import '../../core/design/components/mission_card.dart';
import '../../core/design/components/screen_frame.dart';
import '../../core/design/tasq_tokens.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Profile',
      subtitle: 'Identity, security, plan, integrations, and node pairing.',
      children: [
        MissionCard(
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: TasqColors.champagne.withValues(alpha: 0.18),
                child: const Text('T'),
              ),
              const SizedBox(width: TasqSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('TASQ Operator', style: Theme.of(context).textTheme.titleMedium),
                    Text('Team plan', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: TasqColors.slate)),
                  ],
                ),
              ),
              const Icon(Icons.verified_user, color: TasqColors.emerald),
            ],
          ),
        ),
        const SizedBox(height: TasqSpacing.md),
        const _SettingsTile(icon: Icons.security, title: 'Security', subtitle: 'Passkeys, MFA, sessions, audit log'),
        const _SettingsTile(icon: Icons.integration_instructions, title: 'Integrations', subtitle: 'GitHub, GitLab, Bitbucket, deploy providers'),
        const _SettingsTile(icon: Icons.devices, title: 'Execution nodes', subtitle: 'Desktop, cloud, and remote runners'),
        const _SettingsTile(icon: Icons.payments, title: 'Usage and billing', subtitle: 'Agent minutes, tokens, workspaces, cost'),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: TasqSpacing.md),
      child: MissionCard(
        child: Row(
          children: [
            Icon(icon, color: TasqColors.champagne),
            const SizedBox(width: TasqSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  Text(subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: TasqColors.slate)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: TasqColors.slate),
          ],
        ),
      ),
    );
  }
}
