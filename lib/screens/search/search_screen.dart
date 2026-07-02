import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/history_topic.dart';
import '../../services/mock_history_repository.dart';
import '../../widgets/app_shell.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final repo = MockHistoryRepository();
  String query = '';
  bool rootsOnly = false;
  TopicType? selectedType;
  RangeValues years = RangeValues(-4000, DateTime.now().year.toDouble());
  String sort = 'recent';
  bool compact = false;

  @override Widget build(BuildContext context) {
    return AppShell(selectedIndex: 2, child: SafeArea(child: AnimatedBuilder(animation: repo, builder: (context, _) {
      final results = repo.searchTopics(query, type: selectedType, from: years.start.round(), to: years.end.round(), rootsOnly: rootsOnly, sort: sort);
      return ListView(padding: const EdgeInsets.all(28), children: [
        Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Recherche & gestion des topics', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
          ])),
          FilledButton.icon(onPressed: () => context.go('/create'), icon: const Icon(Icons.add), label: const Text('Créer un topic complet')),
        ]),
        const SizedBox(height: 18),
        Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Chercher : Auguste, huile, Carthage, Empire, Bagdad...'), onChanged: (v) => setState(() => query = v)),
          const SizedBox(height: 14),
          Wrap(spacing: 8, runSpacing: 8, children: [
            FilterChip(label: const Text('Super-topics uniquement'), selected: rootsOnly, onSelected: (v) => setState(() => rootsOnly = v)),
            FilterChip(label: const Text('Affichage compact'), selected: compact, onSelected: (v) => setState(() => compact = v)),
            ChoiceChip(label: const Text('Tous types'), selected: selectedType == null, onSelected: (_) => setState(() => selectedType = null)),
            ...TopicType.values.map((t) => ChoiceChip(label: Text(t.name), selected: selectedType == t, onSelected: (_) => setState(() => selectedType = t))),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Période : ${years.start.round()} → ${years.end.round()}', style: const TextStyle(fontWeight: FontWeight.w800)),
              RangeSlider(values: years, min: -4000, max: DateTime.now().year.toDouble(), divisions: DateTime.now().year + 4000, labels: RangeLabels('${years.start.round()}', '${years.end.round()}'), onChanged: (v) => setState(() => years = v)),
            ])),
            const SizedBox(width: 16),
            SizedBox(width: 220, child: DropdownButtonFormField<String>(value: sort, decoration: const InputDecoration(labelText: 'Trier par'), items: const [
              DropdownMenuItem(value: 'recent', child: Text('Consultés récemment')),
              DropdownMenuItem(value: 'oldest', child: Text('Plus ancien')),
              DropdownMenuItem(value: 'az', child: Text('A → Z')),
            ], onChanged: (v) => setState(() => sort = v ?? 'recent'))),
          ]),
        ]))),
        const SizedBox(height: 18),
        Row(children: [Text('${results.length} résultat(s)', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)), const Spacer(), Text('${repo.getRootTopics().length} super-topics • ${repo.topics.length} topics total')]),
        const SizedBox(height: 10),
        if (compact) Wrap(spacing: 10, runSpacing: 10, children: results.map((t) => ActionChip(avatar: Icon(_icon(t.type), size: 18), label: Text(t.title), onPressed: () => context.go('/topic/${t.id}'))).toList())
        else ...results.map((topic) => Card(child: ListTile(
          leading: CircleAvatar(child: Icon(_icon(topic.type))),
          title: Text(topic.title, style: const TextStyle(fontWeight: FontWeight.w900)),
          subtitle: Text('${topic.periodLabel} • ${topic.type.name}\n${topic.summary}\n${topic.tags.join(' • ')}', maxLines: 4, overflow: TextOverflow.ellipsis),
          isThreeLine: true,
          trailing: PopupMenuButton<String>(onSelected: (value) { if (value == 'open') context.go('/topic/${topic.id}'); if (value == 'child') context.go('/create?parent=${topic.id}'); if (value == 'delete') repo.deleteTopic(topic.id); }, itemBuilder: (_) => const [PopupMenuItem(value: 'open', child: Text('Consulter')), PopupMenuItem(value: 'child', child: Text('Ajouter un sous-topic')), PopupMenuItem(value: 'delete', child: Text('Supprimer'))]),
          onTap: () => context.go('/topic/${topic.id}'),
        ))),
      ]);
    })));
  }

  IconData _icon(TopicType type) => switch (type) { TopicType.empire => Icons.account_balance, TopicType.person => Icons.person, TopicType.economy => Icons.sell, TopicType.civilization => Icons.public, TopicType.place => Icons.place, TopicType.military => Icons.shield, TopicType.religion => Icons.temple_buddhist, TopicType.institution => Icons.apartment, TopicType.concept => Icons.psychology, _ => Icons.label };
}
