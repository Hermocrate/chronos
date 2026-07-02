import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/history_event.dart';
import '../../models/history_note.dart';
import '../../models/history_source.dart';
import '../../models/history_topic.dart';
import '../../services/mock_history_repository.dart';

class CreateTopicScreen extends StatefulWidget {
  final int? initialYear;
  final String? parentId;
  const CreateTopicScreen({super.key, this.initialYear, this.parentId});
  @override State<CreateTopicScreen> createState() => _CreateTopicScreenState();
}

class _CreateTopicScreenState extends State<CreateTopicScreen> {
  final repo = MockHistoryRepository();
  final title = TextEditingController();
  final summary = TextEditingController();
  final description = TextEditingController();
  final question = TextEditingController();
  final hist = TextEditingController();
  final methodology = TextEditingController();
  final geoScope = TextEditingController();
  final political = TextEditingController();
  final economic = TextEditingController();
  final social = TextEditingController();
  final cultural = TextEditingController();
  final start = TextEditingController();
  final end = TextEditingController();
  final lat = TextEditingController();
  final lon = TextEditingController();
  final tags = TextEditingController();
  final aliases = TextEditingController();
  final people = TextEditingController();
  final places = TextEditingController();
  final keywords = TextEditingController();
  final sourceTitle = TextEditingController();
  final sourceAuthor = TextEditingController();
  final sourceRef = TextEditingController();
  final eventTitle = TextEditingController();
  final eventDesc = TextEditingController();
  final eventStart = TextEditingController();
  final eventEnd = TextEditingController();
  final noteTitle = TextEditingController();
  final noteContent = TextEditingController();
  TopicType type = TopicType.other;
  String? parentId;

  @override void initState() {
    super.initState();
    if (widget.initialYear != null) start.text = '${widget.initialYear}';
    parentId = widget.parentId;
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer un topic complet')),
      body: ListView(padding: const EdgeInsets.all(28), children: [
        Text('Nouveau topic historique', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Formulaire exhaustif : identité, période, lieu, contexte, recherche, sources, notes et événements dès la création.'),
        const SizedBox(height: 22),
        _Panel(title: '1. Identité du topic', icon: Icons.badge, children: [
          _field(title, 'Titre', icon: Icons.title),
          _field(summary, 'Résumé court', lines: 3, icon: Icons.subject),
          Row(children: [
            Expanded(child: DropdownButtonFormField<TopicType>(value: type, decoration: const InputDecoration(labelText: 'Type'), items: TopicType.values.map((t) => DropdownMenuItem(value: t, child: Text(t.name))).toList(), onChanged: (v) => setState(() => type = v ?? TopicType.other))),
            const SizedBox(width: 12),
            Expanded(child: DropdownButtonFormField<String?>(value: parentId, decoration: const InputDecoration(labelText: 'Parent / super-topic'), items: [const DropdownMenuItem<String?>(value: null, child: Text('Aucun : super-topic')), ...repo.topics.map((t) => DropdownMenuItem<String?>(value: t.id, child: Text(t.title)))], onChanged: (v) => setState(() => parentId = v))),
          ]),
          const SizedBox(height: 12),
          _field(description, 'Description longue / fiche de synthèse', lines: 5, icon: Icons.article),
        ]),
        _Panel(title: '2. Chronologie et géographie', icon: Icons.public, children: [
          Row(children: [Expanded(child: _field(start, 'Année de début', keyboard: TextInputType.number)), const SizedBox(width: 12), Expanded(child: _field(end, 'Année de fin', keyboard: TextInputType.number))]),
          const SizedBox(height: 12),
          Row(children: [Expanded(child: _field(lat, 'Latitude', keyboard: const TextInputType.numberWithOptions(decimal: true, signed: true))), const SizedBox(width: 12), Expanded(child: _field(lon, 'Longitude', keyboard: const TextInputType.numberWithOptions(decimal: true, signed: true)))]),
          const SizedBox(height: 12),
          _field(geoScope, 'Espace géographique / régions concernées', icon: Icons.map),
        ]),
        _Panel(title: '3. Recherche universitaire', icon: Icons.school, children: [
          _field(question, 'Problématique / question de recherche', lines: 2),
          const SizedBox(height: 12),
          _field(hist, 'Historiographie / débats scientifiques', lines: 3),
          const SizedBox(height: 12),
          _field(methodology, 'Méthodologie / corpus / limites', lines: 3),
        ]),
        _Panel(title: '4. Contextes', icon: Icons.account_tree, children: [
          _field(political, 'Contexte politique', lines: 2), const SizedBox(height: 12),
          _field(economic, 'Contexte économique', lines: 2), const SizedBox(height: 12),
          _field(social, 'Contexte social', lines: 2), const SizedBox(height: 12),
          _field(cultural, 'Contexte culturel / religieux / symbolique', lines: 2),
        ]),
        _Panel(title: '5. Indexation', icon: Icons.sell, children: [
          _field(tags, 'Tags séparés par des virgules'), const SizedBox(height: 12),
          _field(aliases, 'Noms alternatifs / alias'), const SizedBox(height: 12),
          _field(people, 'Personnages liés'), const SizedBox(height: 12),
          _field(places, 'Lieux liés'), const SizedBox(height: 12),
          _field(keywords, 'Mots-clés de recherche'),
        ]),
        _Panel(title: '6. Contenu ajouté dès le départ', icon: Icons.library_add, children: [
          Text('Source initiale', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          Row(children: [Expanded(child: _field(sourceTitle, 'Titre source')), const SizedBox(width: 12), Expanded(child: _field(sourceAuthor, 'Auteur'))]),
          const SizedBox(height: 12), _field(sourceRef, 'Référence / lien / citation courte', lines: 2),
          const Divider(height: 30),
          Text('Événement initial', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          Row(children: [Expanded(child: _field(eventTitle, 'Titre événement')), const SizedBox(width: 12), Expanded(child: _field(eventStart, 'Début', keyboard: TextInputType.number)), const SizedBox(width: 12), Expanded(child: _field(eventEnd, 'Fin', keyboard: TextInputType.number))]),
          const SizedBox(height: 12), _field(eventDesc, 'Description événement', lines: 2),
          const Divider(height: 30),
          Text('Note initiale', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          _field(noteTitle, 'Titre note'), const SizedBox(height: 12), _field(noteContent, 'Contenu note', lines: 4),
        ]),
        const SizedBox(height: 18),
        Row(children: [
          OutlinedButton.icon(onPressed: () => context.go('/search'), icon: const Icon(Icons.close), label: const Text('Annuler')),
          const Spacer(),
          FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save), label: const Text('Créer et ouvrir la fiche')),
        ]),
      ]),
    );
  }

  Widget _field(TextEditingController controller, String label, {int lines = 1, IconData? icon, TextInputType? keyboard}) => TextField(
    controller: controller, maxLines: lines, keyboardType: keyboard,
    decoration: InputDecoration(labelText: label, prefixIcon: icon == null ? null : Icon(icon), alignLabelWithHint: lines > 1),
  );

  List<String> _split(TextEditingController c) => c.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
  int? _int(TextEditingController c) => int.tryParse(c.text.trim());
  double? _double(TextEditingController c) => double.tryParse(c.text.trim().replaceAll(',', '.'));

  void _save() {
    final newEvents = <HistoryEvent>[];
    if (eventTitle.text.trim().isNotEmpty) {
      newEvents.add(HistoryEvent(id: 'event', topicId: 'tmp', title: eventTitle.text.trim(), description: eventDesc.text.trim(), startYear: int.tryParse(eventStart.text.trim()) ?? _int(start) ?? 0, endYear: _int(eventEnd)));
    }
    final newNotes = <HistoryNote>[];
    if (noteTitle.text.trim().isNotEmpty || noteContent.text.trim().isNotEmpty) {
      newNotes.add(HistoryNote(id: 'note', topicId: 'tmp', title: noteTitle.text.trim().isEmpty ? 'Note initiale' : noteTitle.text.trim(), content: noteContent.text.trim(), updatedAt: DateTime.now()));
    }
    final newSources = <HistorySource>[];
    if (sourceTitle.text.trim().isNotEmpty) {
      newSources.add(HistorySource(id: 'source', topicId: 'tmp', title: sourceTitle.text.trim(), author: sourceAuthor.text.trim(), reference: sourceRef.text.trim()));
    }
    final id = repo.addTopicAdvanced(
      title: title.text, parentId: parentId, type: type, summary: summary.text, description: description.text,
      researchQuestion: question.text, historiography: hist.text, methodology: methodology.text, geographicScope: geoScope.text,
      politicalContext: political.text, economicContext: economic.text, socialContext: social.text, culturalContext: cultural.text,
      startYear: _int(start), endYear: _int(end), latitude: _double(lat), longitude: _double(lon),
      tags: _split(tags), aliases: _split(aliases), people: _split(people), places: _split(places), keywords: _split(keywords),
      newEvents: newEvents, newNotes: newNotes, newSources: newSources,
    );
    context.go('/topic/$id');
  }
}

class _Panel extends StatelessWidget {
  final String title; final IconData icon; final List<Widget> children;
  const _Panel({required this.title, required this.icon, required this.children});
  @override Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 18),
    child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [CircleAvatar(child: Icon(icon)), const SizedBox(width: 12), Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900))]),
      const SizedBox(height: 18), ...children,
    ])),
  );
}
