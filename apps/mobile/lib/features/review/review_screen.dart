import 'package:flutter/material.dart';
import '../../core/design/components/mission_card.dart';
import '../../core/design/components/screen_frame.dart';
import '../../core/design/tasq_tokens.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Review',
      subtitle: 'Swipe changes, approve chunks, request revisions.',
      children: [
        MissionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('apps/api/src/modules/billing/billing.service.ts', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontFamily: 'JetBrains Mono', color: TasqColors.slate)),
              const SizedBox(height: TasqSpacing.md),
              const Text('+ Added plan definitions for Free, Pro, Team, Enterprise', style: TextStyle(fontFamily: 'JetBrains Mono')),
              const SizedBox(height: TasqSpacing.sm),
              const Text('+ Added usage aggregation by meter', style: TextStyle(fontFamily: 'JetBrains Mono')),
              const SizedBox(height: TasqSpacing.lg),
              Row(
                children: [
                  Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Reject chunk'))),
                  const SizedBox(width: TasqSpacing.sm),
                  Expanded(child: FilledButton(onPressed: () {}, child: const Text('Approve chunk'))),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
