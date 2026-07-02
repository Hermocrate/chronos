import '../models/research_project.dart';

class ResearchRepository {
  ResearchRepository._();
  static final instance = ResearchRepository._();

  final List<ResearchProject> _projects = [
    ResearchProject(
      id: 'recherche-hermocrate-diplomatie',
      topicId: 'hermocrate',
      topicTitle: 'Hermocrate',
      title: 'Hermocrate et la diplomatie syracusaine pendant la guerre du Péloponnèse',
      question: 'Comment Hermocrate utilise-t-il le discours politique, l’alliance sicilienne et la stratégie militaire pour défendre Syracuse face aux ambitions athéniennes ?',
      hypothesis: 'Hermocrate semble incarner un leadership politique pragmatique : il articule défense de l’autonomie sicilienne, mobilisation rhétorique et adaptation militaire face à une puissance maritime supérieure.',
      plan: '''I. Cadre général
- Syracuse et la Sicile au Ve siècle av. J.-C.
- Guerre du Péloponnèse et ambitions athéniennes
- Enjeux politiques de l’autonomie sicilienne

II. Hermocrate comme acteur diplomatique
- Discours d’unité sicilienne
- Construction d’un front anti-athénien
- Limites de son influence politique

III. Hermocrate comme acteur militaire
- Défense de Syracuse
- Adaptation aux contraintes de la guerre navale
- Rapport entre autorité politique et compétence stratégique

IV. Mémoire et interprétation
- Image transmise par Thucydide
- Comparaison avec Diodore et Xénophon
- Place d’Hermocrate dans l’histoire politique grecque''',
      grid: '''Objet étudié : Hermocrate
Période : Ve siècle av. J.-C.
Espace : Syracuse, Sicile, monde grec
Acteurs : Syracuse, Athènes, cités siciliennes, généraux athéniens
Sources primaires : Thucydide, Xénophon, Diodore de Sicile
Notions : autonomie, hégémonie, stratégie, diplomatie, guerre du Péloponnèse
Points à vérifier : chronologie de son exil, nature de son autorité, réception postérieure
Comparaisons possibles : Périclès, Alcibiade, Brasidas''',
      journal: '''Session initiale
Objectif : établir une problématique exploitable pour une fiche universitaire.

Travail effectué :
- Sujet recentré sur la diplomatie et la stratégie.
- Identification des sources antiques à consulter.
- Construction d’un premier plan en quatre parties.

Questions ouvertes :
- Quelle fiabilité accorder aux discours rapportés par Thucydide ?
- Hermocrate est-il d’abord un stratège, un diplomate ou un chef politique ?

Prochaine étape : isoler les passages de Thucydide sur le congrès de Géla.''',
      createdAt: DateTime(2026, 7, 1),
      updatedAt: DateTime(2026, 7, 1),
    ),
  ];

  List<ResearchProject> get projects => List.unmodifiable(_projects);

  ResearchProject? byId(String id) {
    for (final project in _projects) {
      if (project.id == id) return project;
    }
    return null;
  }

  ResearchProject create({
    required String? topicId,
    required String topicTitle,
    required String title,
    required String question,
    required String hypothesis,
    required String plan,
    required String grid,
    required String journal,
  }) {
    final now = DateTime.now();
    final id = '${now.microsecondsSinceEpoch}-${title.hashCode.abs()}';
    final project = ResearchProject(
      id: id,
      topicId: topicId,
      topicTitle: topicTitle,
      title: title.trim().isEmpty ? 'Recherche sans titre' : title.trim(),
      question: question.trim(),
      hypothesis: hypothesis.trim(),
      plan: plan.trim(),
      grid: grid.trim(),
      journal: journal.trim(),
      createdAt: now,
      updatedAt: now,
    );
    _projects.insert(0, project);
    return project;
  }

  void update(ResearchProject project) {
    final index = _projects.indexWhere((p) => p.id == project.id);
    if (index == -1) return;
    _projects[index] = project.copyWith(updatedAt: DateTime.now());
  }

  void delete(String id) {
    _projects.removeWhere((p) => p.id == id);
  }

  ResearchProject duplicate(String id) {
    final original = byId(id)!;
    final now = DateTime.now();
    final copy = original.copyWith(
      id: '${now.microsecondsSinceEpoch}-${original.title.hashCode.abs()}',
      title: '${original.title} — copie',
      createdAt: now,
      updatedAt: now,
    );
    _projects.insert(0, copy);
    return copy;
  }
}
