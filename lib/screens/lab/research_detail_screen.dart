import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/research_project.dart';
import '../../services/mock_history_repository.dart';
import '../../services/research_repository.dart';
import '../../widgets/app_shell.dart';

class ResearchDetailScreen extends StatefulWidget {
  final String researchId;
  const ResearchDetailScreen({super.key, required this.researchId});

  @override
  State<ResearchDetailScreen> createState() => _ResearchDetailScreenState();
}

class _ResearchDetailScreenState extends State<ResearchDetailScreen> {
  final historyRepo = MockHistoryRepository();
  final researchRepo = ResearchRepository.instance;

  ResearchProject? get project => researchRepo.byId(widget.researchId);

  @override
  Widget build(BuildContext context) {
    final p = project;
    if (p == null) {
      return AppShell(
        selectedIndex: 4,
        child: SafeArea(
          child: Center(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.search_off, size: 42),
                  const SizedBox(height: 12),
                  const Text('Recherche introuvable.'),
                  const SizedBox(height: 16),
                  FilledButton(onPressed: () => context.go('/lab'), child: const Text('Retour à l’atelier')),
                ]),
              ),
            ),
          ),
        ),
      );
    }

    return AppShell(
      selectedIndex: 4,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(28),
          children: [
            Row(
              children: [
                IconButton.filledTonal(onPressed: () => context.go('/lab'), icon: const Icon(Icons.arrow_back)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Recherche', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w900)),
                    Text(p.title, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
                  ]),
                ),
                FilledButton.tonalIcon(onPressed: () => context.go('/lab'), icon: const Icon(Icons.add), label: const Text('Nouvelle recherche')),
              ],
            ),
            const SizedBox(height: 18),
            Wrap(spacing: 10, runSpacing: 10, children: [
              Chip(avatar: const Icon(Icons.account_tree, size: 18), label: Text(p.topicTitle)),
              Chip(avatar: const Icon(Icons.event, size: 18), label: Text('Créée le ${_formatDate(p.createdAt)}')),
              Chip(avatar: const Icon(Icons.update, size: 18), label: Text('Modifiée le ${_formatDate(p.updatedAt)}')),
            ]),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const CircleAvatar(child: Icon(Icons.edit_note)),
                    const SizedBox(width: 12),
                    Expanded(child: Text('Édition directe', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900))),
                    IconButton(tooltip: 'Supprimer', onPressed: () => _confirmDelete(p.id), icon: const Icon(Icons.delete_outline)),
                  ]),
                  const SizedBox(height: 8),
                  Text('Cette page est la fiche de travail de la recherche. Elle est séparée du formulaire de création.', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                  const SizedBox(height: 18),
                  _topicDropdown(p.topicId, (v) {
                    final topic = v == null ? null : historyRepo.maybeTopic(v);
                    _update(p.copyWith(topicId: v, topicTitle: topic?.title ?? 'Sans topic'));
                  }),
                  const SizedBox(height: 12),
                  _liveField(p.title, 'Titre de la recherche', (v) => _update(p.copyWith(title: v))),
                  const SizedBox(height: 12),
                  _liveField(p.question, 'Question de recherche', (v) => _update(p.copyWith(question: v)), lines: 2),
                  const SizedBox(height: 12),
                  _liveField(p.hypothesis, 'Hypothèse / angle d’analyse', (v) => _update(p.copyWith(hypothesis: v)), lines: 3),
                ]),
              ),
            ),
            const SizedBox(height: 16),
            _editableSection('Plan de recherche', Icons.format_list_numbered, p.plan, (v) => _update(p.copyWith(plan: v))),
            const SizedBox(height: 16),
            _editableSection('Grille d’analyse', Icons.grid_on, p.grid, (v) => _update(p.copyWith(grid: v))),
            const SizedBox(height: 16),
            _editableSection('Journal de travail', Icons.history_edu, p.journal, (v) => _update(p.copyWith(journal: v))),
          ],
        ),
      ),
    );
  }

  Widget _editableSection(String title, IconData icon, String value, ValueChanged<String> onChanged) => Card(
    child: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Icon(icon), const SizedBox(width: 10), Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900))]),
        const SizedBox(height: 12),
        _liveField(value, title, onChanged, lines: 11),
      ]),
    ),
  );

  Widget _topicDropdown(String? value, ValueChanged<String?> onChanged) => DropdownButtonFormField<String>(
    value: value,
    decoration: const InputDecoration(labelText: 'Topic de travail'),
    isExpanded: true,
    items: [
      const DropdownMenuItem<String>(value: null, child: Text('Sans topic')),
      ...historyRepo.topics.map((t) => DropdownMenuItem(value: t.id, child: Text('${'  ' * historyRepo.depthOf(t.id)}${t.title}'))),
    ],
    onChanged: onChanged,
  );

  Widget _liveField(String value, String label, ValueChanged<String> onChanged, {int lines = 1}) => TextFormField(
    key: ValueKey('$label-$value'),
    initialValue: value,
    maxLines: lines,
    decoration: InputDecoration(labelText: label, alignLabelWithHint: lines > 1),
    onChanged: onChanged,
  );

  void _update(ResearchProject updated) {
    researchRepo.update(updated);
    setState(() {});
  }


  Future<void> _confirmDelete(String id) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer cette recherche ?'),
        content: const Text('Cette action supprimera la recherche de la session actuelle.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Annuler')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Supprimer')),
        ],
      ),
    );
    if (ok == true) {
      researchRepo.delete(id);
      if (mounted) context.go('/lab');
    }
  }

  String _formatDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
}
