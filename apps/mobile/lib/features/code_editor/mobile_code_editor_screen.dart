import 'package:flutter/material.dart';
import '../../core/design/components/mission_card.dart';
import '../../core/design/components/screen_frame.dart';
import '../../core/design/tasq_tokens.dart';

class MobileCodeEditorScreen extends StatelessWidget {
  const MobileCodeEditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'Code',
      subtitle: 'Touch-first editing with diagnostics, diffs, search, and AI help.',
      children: [
        MissionCard(
          padding: const EdgeInsets.all(TasqSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('tasq_runtime/graph.py', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: TasqColors.slate)),
              const SizedBox(height: TasqSpacing.md),
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  '''
def build_agent_graph(policy: RuntimePolicy) -> AgentGraph:
    planner = PlannerAgent(policy=policy)
    coder = CoderAgent(policy=policy)
    reviewer = ReviewerAgent(policy=policy)
    return AgentGraph([planner, coder, reviewer])
''',
                  style: TextStyle(fontFamily: 'JetBrains Mono', height: 1.45),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
