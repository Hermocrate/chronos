import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../services/mock_history_repository.dart';
import '../../services/research_repository.dart';
import '../../widgets/app_shell.dart';

class LabScreen extends StatefulWidget {
  const LabScreen({super.key});
  @override State<LabScreen> createState() => _LabScreenState();
}

class _LabScreenState extends State<LabScreen> {
  final historyRepo = MockHistoryRepository();
  final researchRepo = ResearchRepository.instance;

  final title = TextEditingController();
  final question = TextEditingController();
  final hypothesis = TextEditingController();
  final plan = TextEditingController();
  final grid = TextEditingController();
  final journal = TextEditingController();
  String? topicSelection;

  @override
  void dispose() {
    title.dispose();
    question.dispose();
    hypothesis.dispose();
    plan.dispose();
    grid.dispose();
    journal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final projects = researchRepo.projects;
    return AppShell(
      selectedIndex: 4,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(28),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Atelier de recherche', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 6),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            LayoutBuilder(builder: (context, constraints) {
              final wide = constraints.maxWidth > 1050;
              if (!wide) {
                return Column(children: [
                  _projectList(projects),
                  const SizedBox(height: 18),
                  _createForm(),
                ]);
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 430, child: _projectList(projects)),
                  const SizedBox(width: 18),
                  Expanded(child: _createForm()),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _projectList(List projects) => Card(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.folder_special),
            const SizedBox(width: 10),
            Expanded(child: Text('Recherches en cours', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900))),
          ]),
          const SizedBox(height: 8),
          const SizedBox(height: 12),
          if (projects.isEmpty)
            const Text('Aucune recherche enregistrée.')
          else
            ...projects.map((p) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => context.go('/lab/${p.id}'),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        const CircleAvatar(radius: 16, child: Icon(Icons.article_outlined, size: 18)),
                        const SizedBox(width: 10),
                        Expanded(child: Text(p.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900))),
                        const Icon(Icons.open_in_new, size: 18),
                      ]),
                      const SizedBox(height: 8),
                      Wrap(spacing: 8, runSpacing: 8, children: [
                        Chip(label: Text(p.topicTitle), avatar: const Icon(Icons.account_tree, size: 16)),
                        Chip(label: Text('MAJ ${_formatDate(p.updatedAt)}'), avatar: const Icon(Icons.schedule, size: 16)),
                      ]),
                      const SizedBox(height: 6),
                      Text(p.question.isEmpty ? 'Aucune question de recherche renseignée.' : p.question, maxLines: 3, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ),
            )),
        ],
      ),
    ),
  );

  Widget _createForm() => Card(
    child: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const CircleAvatar(child: Icon(Icons.add)),
            const SizedBox(width: 12),
            Expanded(child: Text('Créer une recherche', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900))),
          ]),
          const SizedBox(height: 8),
          const SizedBox(height: 18),
          _topicDropdown(topicSelection, (v) => setState(() => topicSelection = v)),
          const SizedBox(height: 12),
          _field(title, 'Titre de la recherche'),
          const SizedBox(height: 12),
          _field(question, 'Question de recherche', lines: 2),
          const SizedBox(height: 12),
          _field(hypothesis, 'Hypothèse / angle d’analyse', lines: 3),
          const SizedBox(height: 12),
          _field(plan, 'Plan de recherche', lines: 8),
          const SizedBox(height: 12),
          _field(grid, 'Grille d’analyse', lines: 7),
          const SizedBox(height: 12),
          _field(journal, 'Journal de travail', lines: 8),
          const SizedBox(height: 16),
          Wrap(spacing: 12, runSpacing: 12, children: [
            FilledButton.icon(onPressed: _createProject, icon: const Icon(Icons.save), label: const Text('Enregistrer et ouvrir')),
            OutlinedButton.icon(onPressed: _clearCreateForm, icon: const Icon(Icons.cleaning_services), label: const Text('Vider')),
          ]),
        ],
      ),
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

  Widget _field(TextEditingController controller, String label, {int lines = 1}) => TextField(
    controller: controller,
    maxLines: lines,
    decoration: InputDecoration(labelText: label, alignLabelWithHint: lines > 1),
  );

  void _createProject() {
    final topic = topicSelection == null ? null : historyRepo.maybeTopic(topicSelection!);
    final project = researchRepo.create(
      topicId: topicSelection,
      topicTitle: topic?.title ?? 'Sans topic',
      title: title.text,
      question: question.text,
      hypothesis: hypothesis.text,
      plan: plan.text,
      grid: grid.text,
      journal: journal.text,
    );
    _clearCreateForm();
    context.go('/lab/${project.id}');
  }

  void _clearCreateForm() {
    setState(() {
      topicSelection = null;
      title.clear();
      question.clear();
      hypothesis.clear();
      plan.clear();
      grid.clear();
      journal.clear();
    });
  }

  String _formatDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
}
