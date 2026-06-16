import 'package:flutter/material.dart';
import '../../features/agents/agents_screen.dart';
import '../../features/deployments/deployments_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/projects/projects_screen.dart';
import '../design/tasq_tokens.dart';

class TasqShell extends StatefulWidget {
  const TasqShell({super.key});

  @override
  State<TasqShell> createState() => _TasqShellState();
}

class _TasqShellState extends State<TasqShell> {
  int _index = 0;

  static const _screens = [
    HomeScreen(),
    AgentsScreen(),
    ProjectsScreen(),
    DeploymentsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: AnimatedSwitcher(
        duration: TasqMotion.standard,
        switchInCurve: TasqMotion.curve,
        switchOutCurve: Curves.easeIn,
        child: _screens[_index],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showNewTasqSheet(context),
        icon: const Icon(Icons.auto_awesome),
        label: const Text('New TASQ'),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(TasqRadius.xl),
          child: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (value) => setState(() => _index = value),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.space_dashboard_outlined), selectedIcon: Icon(Icons.space_dashboard), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.smart_toy_outlined), selectedIcon: Icon(Icons.smart_toy), label: 'Agents'),
              NavigationDestination(icon: Icon(Icons.folder_outlined), selectedIcon: Icon(Icons.folder), label: 'Projects'),
              NavigationDestination(icon: Icon(Icons.rocket_launch_outlined), selectedIcon: Icon(Icons.rocket_launch), label: 'Deploy'),
              NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  void _showNewTasqSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: TasqColors.graphite,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(TasqSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Command a new TASQ', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: TasqSpacing.md),
              const TextField(
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Describe the outcome, repository, constraints, and acceptance criteria...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: TasqSpacing.md),
              FilledButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.keyboard_voice),
                label: const Text('Start with voice or text'),
              ),
            ],
          ),
        );
      },
    );
  }
}
