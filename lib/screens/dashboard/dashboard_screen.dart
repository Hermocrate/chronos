import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/history_topic.dart';
import '../../services/mock_history_repository.dart';
import '../../widgets/app_shell.dart';
import '../../widgets/section_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockHistoryRepository();
    return AppShell(
      selectedIndex: 0,
      child: SafeArea(
        child: AnimatedBuilder(
          animation: repo,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.all(28),
            children: [
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(34),
                  gradient: const LinearGradient(colors: [Color(0xFF4C1D95), Color(0xFF0F766E)]),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Chronos', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900, color: Colors.white)),
                  const SizedBox(height: 10),
                  const Text('Version prototype', style: TextStyle(color: Colors.white, fontSize: 17)),
                  const SizedBox(height: 22),
                  Wrap(spacing: 12, runSpacing: 12, children: [
                    FilledButton.tonalIcon(onPressed: () => context.go('/create'), icon: const Icon(Icons.add), label: const Text('Ajouter un topic')),
                  ]),
                ]),
              ),
              const SizedBox(height: 22),
              Wrap(spacing: 16, runSpacing: 16, children: [
                _StatCard(label: 'Topics', value: '${repo.topics.length}', icon: Icons.account_tree),
                _StatCard(label: 'Super-topics', value: '${repo.getRootTopics().length}', icon: Icons.public),
                _StatCard(label: 'Événements', value: '${repo.events.length}', icon: Icons.timeline),
                _StatCard(label: 'Sources', value: '${repo.sources.length}', icon: Icons.menu_book),
              ]),
              const SizedBox(height: 24),
              SectionCard(
                title: 'Derniers topics consultés',
                subtitle: 'Cliquez sur un topic pour ouvrir sa fiche complète.',
                icon: Icons.history_edu,
                child: Column(
                  children: repo.getRecentTopics().map((topic) => Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(child: Icon(_icon(topic.type))),
                      title: Text(topic.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                      subtitle: Text(topic.summary, maxLines: 2, overflow: TextOverflow.ellipsis),
                      trailing: Text('${topic.startYear ?? '?'} → ${topic.endYear ?? '...'}'),
                      onTap: () => context.go('/topic/${topic.id}'),
                    ),
                  )).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _icon(TopicType type) => switch (type) { TopicType.empire => Icons.account_balance, TopicType.person => Icons.person, TopicType.economy => Icons.sell, TopicType.civilization => Icons.public, _ => Icons.label };
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  const _StatCard({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 220, child: Card(child: Padding(padding: const EdgeInsets.all(20), child: Row(children: [CircleAvatar(child: Icon(icon)), const SizedBox(width: 16), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)), Text(label)])]))));
  }
}
