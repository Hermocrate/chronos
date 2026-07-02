import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/history_topic.dart';
import '../../services/mock_history_repository.dart';
import '../../widgets/app_shell.dart';

class CompareScreen extends StatefulWidget { const CompareScreen({super.key}); @override State<CompareScreen> createState() => _CompareScreenState(); }
class _CompareScreenState extends State<CompareScreen> {
  final repo = MockHistoryRepository();
  String left = 'naissance-ecriture'; String right = 'strategies-finlandaises-continuation'; String searchLeft = ''; String searchRight = '';
  @override Widget build(BuildContext context) {
    final a = repo.getTopic(left); final b = repo.getTopic(right);
    return AppShell(selectedIndex: 3, child: SafeArea(child: ListView(padding: const EdgeInsets.all(28), children: [
      Text('Comparateur historique avancé', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
      const Text('Comparer n’importe quelle forme de topic : empire, personnage, économie, événement...'),
      const SizedBox(height: 18),
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: _SearchPicker(title: 'Topic A', value: left, query: searchLeft, onQuery: (v) => setState(() => searchLeft = v), onChanged: (v) => setState(() => left = v))),
        const SizedBox(width: 14),
        Expanded(child: _SearchPicker(title: 'Topic B', value: right, query: searchRight, onQuery: (v) => setState(() => searchRight = v), onChanged: (v) => setState(() => right = v))),
      ]),
      const SizedBox(height: 18),
      Wrap(spacing: 12, runSpacing: 12, children: [
        _ScoreCard(label: 'Durée A', value: _duration(a)), _ScoreCard(label: 'Durée B', value: _duration(b)),
        _ScoreCard(label: 'Début A', value: '${a.startYear ?? '?'}'), _ScoreCard(label: 'Début B', value: '${b.startYear ?? '?'}'),
        _ScoreCard(label: 'Type A', value: a.type.name), _ScoreCard(label: 'Type B', value: b.type.name),
      ]),
      const SizedBox(height: 18),
      _CompareTable(a: a, b: b),
      const SizedBox(height: 18),
      Row(children: [
        FilledButton.icon(onPressed: () => context.go('/topic/${a.id}'), icon: const Icon(Icons.open_in_new), label: Text('Ouvrir ${a.title}')),
        const SizedBox(width: 12),
        FilledButton.tonalIcon(onPressed: () => context.go('/topic/${b.id}'), icon: const Icon(Icons.open_in_new), label: Text('Ouvrir ${b.title}')),
      ]),
    ])));
  }
  String _duration(HistoryTopic t) { if (t.startYear == null || t.endYear == null) return '?'; return '${(t.endYear! - t.startYear!).abs()} ans'; }
}

class _SearchPicker extends StatelessWidget {
  final String title; final String value; final String query; final ValueChanged<String> onQuery; final ValueChanged<String> onChanged;
  const _SearchPicker({required this.title, required this.value, required this.query, required this.onQuery, required this.onChanged});
  @override Widget build(BuildContext context) {
    final repo = MockHistoryRepository();
    final topics = repo.searchTopics(query, sort: 'recent');
    final selected = repo.maybeTopic(value);
    final items = selected != null && !topics.any((t) => t.id == selected.id) ? [selected, ...topics] : topics;
    return Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w900)), const SizedBox(height: 10),
      TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Rechercher un topic à comparer'), onChanged: onQuery),
      const SizedBox(height: 10),
      DropdownButtonFormField<String>(value: value, isExpanded: true, items: items.map((t) => DropdownMenuItem(value: t.id, child: Text('${t.title} • ${t.type.name}', overflow: TextOverflow.ellipsis))).toList(), onChanged: (v) { if (v != null) onChanged(v); }, decoration: const InputDecoration(labelText: 'Sélection')),
    ])));
  }
}

class _CompareTable extends StatelessWidget { final HistoryTopic a; final HistoryTopic b; const _CompareTable({required this.a, required this.b});
  @override Widget build(BuildContext context) => Table(border: TableBorder.all(color: Colors.black12, borderRadius: BorderRadius.circular(18)), columnWidths: const {0: FlexColumnWidth(1.1), 1: FlexColumnWidth(2), 2: FlexColumnWidth(2)}, children: [
    _row('Critère', a.title, b.title, header: true), _row('Type', a.type.name, b.type.name), _row('Période', a.periodLabel, b.periodLabel), _row('Résumé', a.summary, b.summary),
    _row('Problématique', a.researchQuestion.isEmpty ? '-' : a.researchQuestion, b.researchQuestion.isEmpty ? '-' : b.researchQuestion),
    _row('Contexte politique', a.politicalContext.isEmpty ? '-' : a.politicalContext, b.politicalContext.isEmpty ? '-' : b.politicalContext),
    _row('Contexte économique', a.economicContext.isEmpty ? '-' : a.economicContext, b.economicContext.isEmpty ? '-' : b.economicContext),
    _row('Contexte social', a.socialContext.isEmpty ? '-' : a.socialContext, b.socialContext.isEmpty ? '-' : b.socialContext),
    _row('Contexte culturel', a.culturalContext.isEmpty ? '-' : a.culturalContext, b.culturalContext.isEmpty ? '-' : b.culturalContext),
    _row('Lieux', a.places.join(', '), b.places.join(', ')), _row('Personnages', a.people.join(', '), b.people.join(', ')), _row('Tags', a.tags.join(', '), b.tags.join(', ')),
  ]);
  TableRow _row(String c, String a, String b, {bool header = false}) => TableRow(children: [c,a,b].map((x) => Padding(padding: const EdgeInsets.all(14), child: Text(x.isEmpty ? '-' : x, style: TextStyle(fontWeight: header ? FontWeight.w900 : FontWeight.normal)))).toList());
}
class _ScoreCard extends StatelessWidget { final String label; final String value; const _ScoreCard({required this.label, required this.value}); @override Widget build(BuildContext context) => SizedBox(width: 190, child: Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)), Text(label)])))); }
