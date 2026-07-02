import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/history_topic.dart';
import '../../services/mock_history_repository.dart';
import '../../widgets/section_card.dart';
import '../../widgets/topic_chip.dart';

class TopicDetailScreen extends StatefulWidget {
  final String topicId;
  const TopicDetailScreen({super.key, required this.topicId});
  @override State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  final repo = MockHistoryRepository();

  @override
  void initState() { super.initState(); repo.markViewed(widget.topicId); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: repo,
      builder: (context, _) {
        final topic = repo.getTopic(widget.topicId);
        final parents = repo.getParents(widget.topicId);
        final children = repo.getChildren(widget.topicId);
        final events = repo.getEventsByTopic(widget.topicId);
        final notes = repo.getNotesByTopic(widget.topicId);
        final sources = repo.getSourcesByTopic(widget.topicId);
        return Scaffold(
          appBar: AppBar(title: Text(topic.title), actions: [
            IconButton(tooltip: 'Modifier la fiche', onPressed: () => _editTopic(topic), icon: const Icon(Icons.edit)),
            IconButton(tooltip: 'Supprimer le topic', onPressed: () { repo.deleteTopic(topic.id); context.go('/search'); }, icon: const Icon(Icons.delete_outline)),
          ]),
          body: ListView(padding: const EdgeInsets.all(28), children: [
            Container(
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(34), gradient: const LinearGradient(colors: [Color(0xFF111827), Color(0xFF4C1D95)])),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(topic.title, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900, color: Colors.white)),
                const SizedBox(height: 8),
                Text(topic.summary, style: const TextStyle(color: Colors.white, fontSize: 17)),
                const SizedBox(height: 14),
                Wrap(spacing: 8, runSpacing: 8, children: [TopicChip(topic: topic), ...topic.tags.map((tag) => Chip(label: Text(tag)))]),
              ]),
            ),
            const SizedBox(height: 18),
            Wrap(spacing: 12, runSpacing: 12, children: [
              _ActionButton(icon: Icons.edit, label: 'Modifier fiche', onTap: () => _editTopic(topic)),
              _ActionButton(icon: Icons.account_tree, label: 'Ajouter sous-topic', onTap: () => context.go('/create?parent=${topic.id}')),
              _ActionButton(icon: Icons.menu_book, label: 'Ajouter source', onTap: () => _addSource(topic.id)),
              _ActionButton(icon: Icons.note_add, label: 'Ajouter note', onTap: () => _addNote(topic.id)),
              _ActionButton(icon: Icons.timeline, label: 'Ajouter événement', onTap: () => _addEvent(topic.id)),
            ]),
            const SizedBox(height: 18),
            SectionCard(title: 'Vue de synthèse', icon: Icons.analytics, child: Wrap(spacing: 14, runSpacing: 14, children: [
              _MiniMetric(label: 'Période', value: topic.periodLabel),
              _MiniMetric(label: 'Sur-topics', value: '${parents.length}'),
              _MiniMetric(label: 'Sous-topics', value: '${children.length}'),
              _MiniMetric(label: 'Notes', value: '${notes.length}'),
              _MiniMetric(label: 'Sources', value: '${sources.length}'),
            ])),
            const SizedBox(height: 16),
            SectionCard(title: 'Sur-topics / parents', subtitle: 'Chemin de classement du topic actuel.', icon: Icons.account_tree_outlined, child: parents.isEmpty ? const Text('Aucun sur-topic : ce topic est un super-topic.') : Wrap(spacing: 10, runSpacing: 10, children: parents.map((parent) => ActionChip(avatar: const Icon(Icons.arrow_upward, size: 16), label: Text(parent.title), onPressed: () => context.go('/topic/${parent.id}'))).toList())),
            const SizedBox(height: 16),
            SectionCard(title: 'Description complète', icon: Icons.article, child: SelectableText(topic.description.isEmpty ? 'Aucune description détaillée.' : topic.description)),
            const SizedBox(height: 16),
            SectionCard(title: 'Problématique & méthode', icon: Icons.school, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _InfoLine(label: 'Question', value: topic.researchQuestion),
              _InfoLine(label: 'Historiographie', value: topic.historiography),
              _InfoLine(label: 'Méthodologie', value: topic.methodology),
            ])),
            const SizedBox(height: 16),
            SectionCard(title: 'Contextes', icon: Icons.account_balance, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _InfoLine(label: 'Géographie', value: topic.geographicScope),
              _InfoLine(label: 'Politique', value: topic.politicalContext),
              _InfoLine(label: 'Économique', value: topic.economicContext),
              _InfoLine(label: 'Social', value: topic.socialContext),
              _InfoLine(label: 'Culturel', value: topic.culturalContext),
            ])),
            const SizedBox(height: 16),
            SectionCard(
              title: 'Sous-topics',
              subtitle: 'Vue visuelle des branches directement rattachées à ce topic.',
              icon: Icons.schema,
              child: children.isEmpty
                ? const Text('Aucun sous-topic pour le moment.')
                : Wrap(spacing: 14, runSpacing: 14, children: children.map((child) => InkWell(
                    onTap: () => context.go('/topic/${child.id}'),
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      width: 280,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(.22)), color: Theme.of(context).colorScheme.primary.withOpacity(.06)),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [CircleAvatar(child: Icon(_icon(child.type))), const SizedBox(width: 10), Expanded(child: Text(child.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900)))]),
                        const SizedBox(height: 10),
                        Text(child.summary, maxLines: 3, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 8),
                        Text(child.periodLabel, style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w800)),
                      ]),
                    ),
                  )).toList()),
            ),
            const SizedBox(height: 16),
            SectionCard(title: 'Événements liés', icon: Icons.timeline, child: events.isEmpty ? const Text('Aucun événement lié.') : Column(children: events.map((event) => Card(child: ListTile(leading: CircleAvatar(child: Text('${event.startYear}')), title: Text(event.title, style: const TextStyle(fontWeight: FontWeight.w800)), subtitle: Text(event.description), trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => repo.deleteEvent(event.id))))).toList())),
            const SizedBox(height: 16),
            SectionCard(title: 'Notes de recherche', subtitle: 'Tu peux ajouter plusieurs notes distinctes pour séparer hypothèses, lectures, idées et brouillons.', icon: Icons.note_alt, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Align(alignment: Alignment.centerLeft, child: FilledButton.tonalIcon(onPressed: () => _addNote(topic.id), icon: const Icon(Icons.add), label: const Text('Ajouter une note'))),
              const SizedBox(height: 12),
              if (notes.isEmpty) const Text('Aucune note.') else ...notes.map((note) => Card(child: ListTile(title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.w800)), subtitle: Text(note.content), trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => repo.deleteNote(note.id))))),
            ])),
            const SizedBox(height: 16),
            SectionCard(title: 'Sources & bibliographie du topic', subtitle: 'Les sources font partie de la fiche topic.', icon: Icons.menu_book, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Align(alignment: Alignment.centerLeft, child: FilledButton.tonalIcon(onPressed: () => _addSource(topic.id), icon: const Icon(Icons.add), label: const Text('Ajouter une source'))),
              const SizedBox(height: 12),
              if (sources.isEmpty) const Text('Aucune source.') else ...sources.map((source) => Card(child: ListTile(leading: const Icon(Icons.menu_book), title: Text(source.title, style: const TextStyle(fontWeight: FontWeight.w800)), subtitle: Text('${source.author} — ${source.reference}'), trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => repo.deleteSource(source.id))))),
            ])),
          ]),
        );
      },
    );
  }

  void _editTopic(HistoryTopic topic) {
    final title = TextEditingController(text: topic.title);
    final summary = TextEditingController(text: topic.summary);
    final description = TextEditingController(text: topic.description);
    final question = TextEditingController(text: topic.researchQuestion);
    final hist = TextEditingController(text: topic.historiography);
    final method = TextEditingController(text: topic.methodology);
    final geo = TextEditingController(text: topic.geographicScope);
    final political = TextEditingController(text: topic.politicalContext);
    final economic = TextEditingController(text: topic.economicContext);
    final social = TextEditingController(text: topic.socialContext);
    final cultural = TextEditingController(text: topic.culturalContext);
    final start = TextEditingController(text: topic.startYear?.toString() ?? '');
    final end = TextEditingController(text: topic.endYear?.toString() ?? '');
    final lat = TextEditingController(text: topic.latitude?.toString() ?? '');
    final lon = TextEditingController(text: topic.longitude?.toString() ?? '');
    final tags = TextEditingController(text: topic.tags.join(', '));
    TopicType type = topic.type;

    showDialog<void>(context: context, builder: (dialogContext) => StatefulBuilder(builder: (context, setLocalState) => AlertDialog(
      title: const Text('Modifier la fiche topic'),
      content: SizedBox(width: 760, child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        _dialogField(title, 'Titre'), const SizedBox(height: 10),
        DropdownButtonFormField<TopicType>(value: type, decoration: const InputDecoration(labelText: 'Type'), items: TopicType.values.map((t) => DropdownMenuItem(value: t, child: Text(t.name))).toList(), onChanged: (v) => setLocalState(() => type = v ?? type)),
        const SizedBox(height: 10), _dialogField(summary, 'Résumé', lines: 3),
        const SizedBox(height: 10), _dialogField(description, 'Description complète', lines: 5),
        const SizedBox(height: 10), Row(children: [Expanded(child: _dialogField(start, 'Début', keyboard: TextInputType.number)), const SizedBox(width: 10), Expanded(child: _dialogField(end, 'Fin', keyboard: TextInputType.number))]),
        const SizedBox(height: 10), Row(children: [Expanded(child: _dialogField(lat, 'Latitude')), const SizedBox(width: 10), Expanded(child: _dialogField(lon, 'Longitude'))]),
        const SizedBox(height: 10), _dialogField(question, 'Question de recherche', lines: 2),
        const SizedBox(height: 10), _dialogField(hist, 'Historiographie', lines: 3),
        const SizedBox(height: 10), _dialogField(method, 'Méthodologie', lines: 3),
        const SizedBox(height: 10), _dialogField(geo, 'Espace géographique', lines: 2),
        const SizedBox(height: 10), _dialogField(political, 'Contexte politique', lines: 2),
        const SizedBox(height: 10), _dialogField(economic, 'Contexte économique', lines: 2),
        const SizedBox(height: 10), _dialogField(social, 'Contexte social', lines: 2),
        const SizedBox(height: 10), _dialogField(cultural, 'Contexte culturel', lines: 2),
        const SizedBox(height: 10), _dialogField(tags, 'Tags séparés par virgules'),
      ]))),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Annuler')),
        FilledButton(onPressed: () {
          repo.updateTopic(topic.copyWith(
            title: title.text.trim().isEmpty ? topic.title : title.text.trim(),
            type: type,
            summary: summary.text.trim(),
            description: description.text.trim(),
            researchQuestion: question.text.trim(),
            historiography: hist.text.trim(),
            methodology: method.text.trim(),
            geographicScope: geo.text.trim(),
            politicalContext: political.text.trim(),
            economicContext: economic.text.trim(),
            socialContext: social.text.trim(),
            culturalContext: cultural.text.trim(),
            startYear: int.tryParse(start.text.trim()),
            endYear: int.tryParse(end.text.trim()),
            latitude: double.tryParse(lat.text.trim().replaceAll(',', '.')),
            longitude: double.tryParse(lon.text.trim().replaceAll(',', '.')),
            tags: tags.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
          ));
          Navigator.pop(dialogContext);
        }, child: const Text('Enregistrer')),
      ],
    )));
  }

  Widget _dialogField(TextEditingController c, String label, {int lines = 1, TextInputType? keyboard}) => TextField(controller: c, maxLines: lines, keyboardType: keyboard, decoration: InputDecoration(labelText: label, alignLabelWithHint: lines > 1));

  void _addSource(String topicId) {
    final title = TextEditingController(); final author = TextEditingController(); final ref = TextEditingController();
    showDialog<void>(context: context, builder: (context) => AlertDialog(title: const Text('Ajouter une source'), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: title, decoration: const InputDecoration(labelText: 'Titre')), const SizedBox(height: 10), TextField(controller: author, decoration: const InputDecoration(labelText: 'Auteur')), const SizedBox(height: 10), TextField(controller: ref, decoration: const InputDecoration(labelText: 'Référence / lien / citation'), maxLines: 3)]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')), FilledButton(onPressed: () { repo.addSource(topicId, title.text.trim().isEmpty ? 'Source sans titre' : title.text.trim(), author.text.trim(), ref.text.trim()); Navigator.pop(context); }, child: const Text('Ajouter'))]));
  }

  void _addNote(String topicId) {
    final title = TextEditingController(); final content = TextEditingController();
    showDialog<void>(context: context, builder: (context) => AlertDialog(title: const Text('Ajouter une note de recherche'), content: SizedBox(width: 520, child: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: title, decoration: const InputDecoration(labelText: 'Titre')), const SizedBox(height: 10), TextField(controller: content, decoration: const InputDecoration(labelText: 'Contenu'), maxLines: 7)])), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')), FilledButton(onPressed: () { repo.addNote(topicId, title.text.trim().isEmpty ? 'Note' : title.text.trim(), content.text.trim()); Navigator.pop(context); }, child: const Text('Ajouter'))]));
  }

  void _addEvent(String topicId) {
    final title = TextEditingController(); final desc = TextEditingController(); final start = TextEditingController(); final end = TextEditingController();
    showDialog<void>(context: context, builder: (context) => AlertDialog(title: const Text('Ajouter un événement'), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: title, decoration: const InputDecoration(labelText: 'Titre')), const SizedBox(height: 10), TextField(controller: start, decoration: const InputDecoration(labelText: 'Année début'), keyboardType: TextInputType.number), const SizedBox(height: 10), TextField(controller: end, decoration: const InputDecoration(labelText: 'Année fin optionnelle'), keyboardType: TextInputType.number), const SizedBox(height: 10), TextField(controller: desc, decoration: const InputDecoration(labelText: 'Description'), maxLines: 3)]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')), FilledButton(onPressed: () { repo.addEvent(topicId, title.text.trim().isEmpty ? 'Événement' : title.text.trim(), desc.text.trim(), int.tryParse(start.text.trim()) ?? 0, int.tryParse(end.text.trim())); Navigator.pop(context); }, child: const Text('Ajouter'))]));
  }

  IconData _icon(TopicType type) => switch (type) { TopicType.empire => Icons.account_balance, TopicType.person => Icons.person, TopicType.economy => Icons.sell, TopicType.civilization => Icons.public, TopicType.place => Icons.place, TopicType.military => Icons.shield, TopicType.religion => Icons.temple_buddhist, TopicType.institution => Icons.apartment, TopicType.technology => Icons.construction, TopicType.concept => Icons.psychology, _ => Icons.label };
}

class _InfoLine extends StatelessWidget {
  final String label; final String value;
  const _InfoLine({required this.label, required this.value});
  @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 10), child: RichText(text: TextSpan(style: DefaultTextStyle.of(context).style, children: [TextSpan(text: '$label : ', style: const TextStyle(fontWeight: FontWeight.w900)), TextSpan(text: value.isEmpty ? 'Non renseigné' : value)])));
}

class _ActionButton extends StatelessWidget {
  final IconData icon; final String label; final VoidCallback onTap;
  const _ActionButton({required this.icon, required this.label, required this.onTap});
  @override Widget build(BuildContext context) => FilledButton.tonalIcon(onPressed: onTap, icon: Icon(icon), label: Text(label));
}

class _MiniMetric extends StatelessWidget {
  final String label; final String value;
  const _MiniMetric({required this.label, required this.value});
  @override Widget build(BuildContext context) => Container(width: 190, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary.withOpacity(.08), borderRadius: BorderRadius.circular(22)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)), Text(label)]));
}
