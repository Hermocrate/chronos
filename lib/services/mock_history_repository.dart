import 'package:flutter/foundation.dart';
import '../models/history_event.dart';
import '../models/history_note.dart';
import '../models/history_source.dart';
import '../models/history_topic.dart';

class MockHistoryRepository extends ChangeNotifier {
  MockHistoryRepository._();
  static final MockHistoryRepository instance = MockHistoryRepository._();
  factory MockHistoryRepository() => instance;

  final List<HistoryTopic> topics = [
    HistoryTopic(
      id: 'antiquite',
      title: 'Antiquité',
      type: TopicType.concept,
      summary: 'Période historique couvrant les premières civilisations écrites jusqu’à la fin progressive du monde antique.',
      description: 'Super-topic de classement pour les civilisations antiques, les sources écrites anciennes, les acteurs politiques et les débats historiographiques liés au monde méditerranéen et proche-oriental.',
      researchQuestion: 'Comment les sociétés antiques produisent-elles, transmettent-elles et institutionnalisent-elles le pouvoir et la mémoire ?',
      geographicScope: 'Méditerranée, Proche-Orient, monde grec et égéen',
      startYear: -4000,
      endYear: 476,
      latitude: 35.0,
      longitude: 18.0,
      lastViewedAt: DateTime(2026, 7, 1, 18, 20),
      tags: ['période', 'antiquité', 'méditerranée'],
      keywords: ['écriture', 'cités', 'sources antiques'],
    ),
    HistoryTopic(
      id: 'naissance-ecriture',
      parentId: 'antiquite',
      title: 'Invention de l’écriture',
      type: TopicType.technology,
      summary: 'Développement des premiers systèmes graphiques durables, notamment en Mésopotamie et en Égypte, pour administrer, compter, transmettre et mémoriser.',
      description: 'L’écriture apparaît dans plusieurs espaces sous des formes différentes. En Mésopotamie, les premiers usages sont fortement liés à l’administration, aux échanges et à la comptabilité. L’évolution vers des usages narratifs, juridiques et religieux transforme profondément la conservation de l’information historique.',
      researchQuestion: 'Dans quelle mesure l’écriture naît-elle d’un besoin administratif avant de devenir un outil culturel et politique ?',
      historiography: 'Débats sur les origines multiples de l’écriture, la place des tablettes comptables et la relation entre urbanisation et administration.',
      methodology: 'Comparer les tablettes archaïques, les sceaux, les contextes archéologiques et les premiers usages institutionnels.',
      geographicScope: 'Mésopotamie, Égypte, Levant',
      politicalContext: 'Cités et administrations palatiales ou temple-palais.',
      economicContext: 'Comptabilité, stockage, échanges, redistribution.',
      socialContext: 'Émergence de spécialistes de l’écriture et de milieux scribaux.',
      culturalContext: 'Passage progressif de signes administratifs à des usages religieux, littéraires et juridiques.',
      startYear: -3400,
      endYear: -3000,
      latitude: 31.32,
      longitude: 45.64,
      lastViewedAt: DateTime(2026, 7, 1, 18, 10),
      tags: ['écriture', 'mésopotamie', 'administration'],
      aliases: ['naissance de l’écriture', 'proto-écriture'],
      places: ['Uruk', 'Sumer', 'Égypte'],
      keywords: ['cunéiforme', 'hiéroglyphes', 'scribes'],
    ),
    HistoryTopic(
      id: 'monde-grec-classique',
      parentId: 'antiquite',
      title: 'Monde grec classique',
      type: TopicType.civilization,
      summary: 'Cadre politique et culturel des cités grecques, de la guerre du Péloponnèse, des discours politiques et des traditions philosophiques.',
      description: 'Super-topic intermédiaire pour relier personnages, événements et textes liés à Athènes, Syracuse, Critias, Hermocrate et Platon.',
      researchQuestion: 'Comment les crises politiques et militaires du Ve siècle av. J.-C. transforment-elles les représentations du pouvoir ?',
      geographicScope: 'Grèce égéenne, Sicile grecque, Athènes, Syracuse',
      startYear: -500,
      endYear: -323,
      latitude: 37.98,
      longitude: 23.72,
      lastViewedAt: DateTime(2026, 7, 1, 17, 55),
      tags: ['grèce', 'cités', 'guerre du péloponnèse'],
      places: ['Athènes', 'Syracuse'],
      keywords: ['oligarchie', 'démocratie', 'stratégie'],
    ),
    HistoryTopic(
      id: 'hermocrate',
      parentId: 'monde-grec-classique',
      title: 'Hermocrate',
      type: TopicType.person,
      summary: 'Homme politique et stratège syracusain associé à la résistance de Syracuse face à l’expédition athénienne en Sicile.',
      description: 'Hermocrate apparaît dans les récits de la guerre du Péloponnèse comme un acteur important de la politique sicilienne. Il est généralement associé à Syracuse, à la diplomatie inter-cités et à la mobilisation contre l’expédition athénienne.',
      researchQuestion: 'Comment Hermocrate articule-t-il stratégie militaire, discours politique et défense de Syracuse ?',
      historiography: 'Le personnage est connu principalement par des traditions littéraires grecques, notamment Thucydide, ce qui impose une analyse critique des récits.',
      methodology: 'Croiser récit thucydidéen, contexte sicilien, dynamique des alliances et représentations du commandement.',
      geographicScope: 'Syracuse et Sicile grecque',
      politicalContext: 'Conflits entre cités grecques, alliances instables et pression athénienne.',
      startYear: -450,
      endYear: -407,
      latitude: 37.07,
      longitude: 15.29,
      lastViewedAt: DateTime(2026, 7, 1, 17, 35),
      tags: ['personne', 'syracuse', 'stratégie'],
      aliases: ['Hermocrates'],
      people: ['Thucydide'],
      places: ['Syracuse', 'Sicile'],
      keywords: ['expédition de Sicile', 'commandement'],
    ),
    HistoryTopic(
      id: 'critias',
      parentId: 'monde-grec-classique',
      title: 'Critias',
      type: TopicType.person,
      summary: 'Personnage athénien lié aux milieux aristocratiques, à la crise politique d’Athènes et au régime des Trente.',
      description: 'Critias est une figure controversée de la fin du Ve siècle av. J.-C. Il est associé à la culture aristocratique athénienne, aux cercles intellectuels et au régime oligarchique des Trente Tyrans après la défaite d’Athènes.',
      researchQuestion: 'Comment Critias permet-il d’étudier les tensions entre aristocratie, philosophie, violence politique et crise démocratique ?',
      historiography: 'Son image dépend de sources hostiles ou postérieures, ce qui invite à distinguer le personnage historique de sa construction mémorielle.',
      methodology: 'Analyser les sources littéraires, le contexte politique athénien et les traditions liées à Socrate et Platon.',
      geographicScope: 'Athènes',
      politicalContext: 'Défaite athénienne, oligarchie, régime des Trente.',
      socialContext: 'Milieux aristocratiques et réseaux intellectuels.',
      culturalContext: 'Traditions philosophiques et mémoires politiques athéniennes.',
      startYear: -460,
      endYear: -403,
      latitude: 37.98,
      longitude: 23.72,
      lastViewedAt: DateTime(2026, 7, 1, 17, 20),
      tags: ['personne', 'athènes', 'oligarchie'],
      people: ['Socrate', 'Platon'],
      places: ['Athènes'],
      keywords: ['trente tyrans', 'aristocratie'],
    ),
    HistoryTopic(
      id: 'moyen-age',
      title: 'Moyen Âge',
      type: TopicType.concept,
      summary: 'Période de transition, de recomposition politique, religieuse, militaire et technique entre Antiquité tardive et débuts modernes.',
      description: 'Super-topic pour classer événements, objets, institutions et pratiques médiévales.',
      geographicScope: 'Europe, Méditerranée, mondes nordiques',
      startYear: 476,
      endYear: 1492,
      latitude: 48.0,
      longitude: 8.0,
      lastViewedAt: DateTime(2026, 7, 1, 16, 50),
      tags: ['période', 'moyen âge'],
      keywords: ['féodalité', 'monastères', 'armes'],
    ),
    HistoryTopic(
      id: 'viking-age',
      parentId: 'moyen-age',
      title: 'Âge viking',
      type: TopicType.culture,
      summary: 'Période d’expansion, de raids, de commerce et d’implantations scandinaves en Europe et au-delà.',
      description: 'Cadre d’étude des sociétés scandinaves et de leurs interactions avec les mondes insulaires, francs, slaves et byzantins.',
      startYear: 750,
      endYear: 1066,
      latitude: 60.0,
      longitude: 10.0,
      lastViewedAt: DateTime(2026, 7, 1, 16, 40),
      tags: ['vikings', 'scandinavie', 'raids'],
      places: ['Scandinavie', 'îles Britanniques'],
      keywords: ['raids', 'commerce', 'christianisation'],
    ),
    HistoryTopic(
      id: 'lindisfarne-raid',
      parentId: 'viking-age',
      title: 'Raid sur le monastère de Lindisfarne',
      type: TopicType.event,
      summary: 'Raid mené en 793 contre le monastère de Lindisfarne, souvent retenu comme un jalon symbolique du début de l’âge viking.',
      description: 'L’attaque de Lindisfarne frappe un centre religieux prestigieux de Northumbrie. Son retentissement dans les sources chrétiennes contribue à construire l’image des raids vikings comme rupture violente dans l’Occident insulaire.',
      researchQuestion: 'Pourquoi le raid de Lindisfarne est-il devenu un repère mémoriel majeur de l’âge viking ?',
      historiography: 'Les débats portent sur le caractère réellement inaugural du raid et sur la force symbolique créée par les sources monastiques.',
      methodology: 'Croiser annales, lettres, archéologie monastique et contexte des réseaux maritimes nordiques.',
      geographicScope: 'Northumbrie, îles Britanniques, mer du Nord',
      politicalContext: 'Royaumes anglo-saxons et contacts maritimes scandinaves.',
      culturalContext: 'Choc mémoriel dans les milieux ecclésiastiques chrétiens.',
      startYear: 793,
      endYear: 793,
      latitude: 55.67,
      longitude: -1.80,
      lastViewedAt: DateTime(2026, 7, 1, 16, 25),
      tags: ['event', 'vikings', 'monastère'],
      aliases: ['attaque de Lindisfarne'],
      places: ['Lindisfarne', 'Northumbrie'],
      keywords: ['raid', 'monastère', 'âge viking'],
    ),
    HistoryTopic(
      id: 'armement-medieval',
      parentId: 'moyen-age',
      title: 'Armement médiéval européen',
      type: TopicType.military,
      summary: 'Évolution des armes, protections, usages tactiques et représentations sociales de la guerre au Moyen Âge.',
      description: 'Cadre pour classer objets militaires, techniques de combat, statuts sociaux et débats sur l’efficacité des armes.',
      startYear: 500,
      endYear: 1500,
      latitude: 47.0,
      longitude: 5.0,
      lastViewedAt: DateTime(2026, 7, 1, 16, 5),
      tags: ['armes', 'guerre', 'moyen âge'],
      keywords: ['épée', 'armure', 'chevalerie'],
    ),
    HistoryTopic(
      id: 'epee-batarde',
      parentId: 'armement-medieval',
      title: 'Épée bâtarde',
      type: TopicType.military,
      summary: 'Épée à une main et demie associée aux évolutions techniques et tactiques de la fin du Moyen Âge.',
      description: 'L’épée bâtarde, ou épée à une main et demie, permet une prise variable et s’inscrit dans un contexte de diversification des armes blanches, des protections et des pratiques martiales européennes.',
      researchQuestion: 'Comment l’épée bâtarde reflète-t-elle les transformations du combat aristocratique et des techniques d’armes à la fin du Moyen Âge ?',
      historiography: 'La terminologie moderne peut être flottante : il faut distinguer les catégories muséales, les sources de combat et les usages historiques.',
      methodology: 'Comparer typologies d’armes, traités de combat, iconographie et conservation matérielle.',
      geographicScope: 'Europe occidentale et centrale',
      socialContext: 'Culture chevaleresque, formation martiale, distinction sociale.',
      culturalContext: 'Représentations de l’épée dans les imaginaires guerriers.',
      startYear: 1350,
      endYear: 1550,
      latitude: 47.37,
      longitude: 8.54,
      lastViewedAt: DateTime(2026, 7, 1, 15, 50),
      tags: ['arme', 'épée', 'moyen âge'],
      aliases: ['épée à une main et demie', 'bastard sword'],
      keywords: ['HEMA', 'typologie', 'combat'],
    ),
    HistoryTopic(
      id: 'islande-medievale',
      parentId: 'moyen-age',
      title: 'Islande médiévale',
      type: TopicType.place,
      summary: 'Société insulaire nordique, traditions juridiques, sagas et structures politiques de l’Islande médiévale.',
      description: 'Cadre d’étude pour les institutions islandaises, les sagas et les traditions politiques nordiques.',
      startYear: 870,
      endYear: 1262,
      latitude: 64.96,
      longitude: -19.02,
      lastViewedAt: DateTime(2026, 7, 1, 15, 25),
      tags: ['islande', 'sagas', 'droit'],
      keywords: ['althing', 'sagas', 'norrois'],
    ),
    HistoryTopic(
      id: 'serment-grutlli',
      parentId: 'islande-medievale',
      title: 'Serment du Grutlli',
      type: TopicType.event,
      summary: 'Topic de travail consacré à un serment ou épisode désigné comme “Grutlli”, à documenter et vérifier précisément dans les sources.',
      description: 'Cette fiche est volontairement construite comme topic de recherche : le terme doit être contrôlé dans les sources primaires ou secondaires afin d’éviter une confusion de transcription, de traduction ou de tradition locale.',
      researchQuestion: 'À quel épisode, lieu ou tradition le “serment du Grutlli” renvoie-t-il exactement ?',
      historiography: 'À compléter après identification sûre du terme et du corpus pertinent.',
      methodology: 'Vérifier variantes orthographiques, langue d’origine, édition de source et contexte géographique.',
      geographicScope: 'À préciser',
      startYear: 1000,
      endYear: 1262,
      latitude: 64.96,
      longitude: -19.02,
      lastViewedAt: DateTime(2026, 7, 1, 15, 10),
      tags: ['recherche', 'serment', 'à vérifier'],
      aliases: ['Grutlli'],
      keywords: ['serment', 'source à identifier'],
    ),
    HistoryTopic(
      id: 'epoque-contemporaine',
      title: 'Époque contemporaine',
      type: TopicType.concept,
      summary: 'Période des États-nations, guerres mondiales, idéologies de masse, technologies militaires et recompositions géopolitiques.',
      description: 'Super-topic pour classer des recherches contemporaines et militaires.',
      startYear: 1789,
      endYear: DateTime.now().year,
      latitude: 50.0,
      longitude: 15.0,
      lastViewedAt: DateTime(2026, 7, 1, 14, 55),
      tags: ['période', 'contemporain'],
      keywords: ['guerre', 'états', 'stratégie'],
    ),
    HistoryTopic(
      id: 'seconde-guerre-mondiale',
      parentId: 'epoque-contemporaine',
      title: 'Seconde Guerre mondiale',
      type: TopicType.military,
      summary: 'Conflit mondial structurant les relations internationales, les fronts militaires et les sociétés du XXe siècle.',
      description: 'Cadre global pour comparer les fronts, stratégies, alliances et expériences de guerre.',
      startYear: 1939,
      endYear: 1945,
      latitude: 52.0,
      longitude: 18.0,
      lastViewedAt: DateTime(2026, 7, 1, 14, 30),
      tags: ['guerre', 'xxe siècle'],
      keywords: ['fronts', 'alliances', 'stratégie'],
    ),
    HistoryTopic(
      id: 'guerre-continuation',
      parentId: 'seconde-guerre-mondiale',
      title: 'Guerre de Continuation',
      type: TopicType.military,
      summary: 'Conflit entre la Finlande et l’Union soviétique de 1941 à 1944, lié au contexte militaire du front de l’Est.',
      description: 'La guerre de Continuation prolonge les tensions issues de la guerre d’Hiver et s’inscrit dans le contexte plus large de la Seconde Guerre mondiale.',
      startYear: 1941,
      endYear: 1944,
      latitude: 62.0,
      longitude: 27.0,
      lastViewedAt: DateTime(2026, 7, 1, 14, 15),
      tags: ['finlande', 'urss', 'seconde guerre mondiale'],
      places: ['Finlande', 'Carélie'],
      keywords: ['front de l’est', 'guerre d’hiver'],
    ),
    HistoryTopic(
      id: 'strategies-finlandaises-continuation',
      parentId: 'guerre-continuation',
      title: 'Stratégies militaires finlandaises pendant la guerre de Continuation',
      type: TopicType.military,
      summary: 'Étude des choix opérationnels finlandais, de la défense en terrain difficile, de la mobilité, du renseignement et des contraintes politiques entre 1941 et 1944.',
      description: 'Ce topic analyse l’adaptation militaire finlandaise : connaissance du terrain, fortifications, opérations en forêt, logistique limitée, coordination avec l’Allemagne et marge politique face à l’URSS.',
      researchQuestion: 'Comment la Finlande adapte-t-elle ses stratégies militaires à ses ressources limitées, au terrain et aux contraintes diplomatiques de la guerre de Continuation ?',
      historiography: 'Débats sur l’autonomie stratégique finlandaise, la relation avec l’Allemagne et les objectifs réels de la guerre.',
      methodology: 'Comparer cartes opérationnelles, mémoires militaires, archives diplomatiques et études récentes sur le front finlandais.',
      geographicScope: 'Finlande, Carélie, isthme de Carélie, front nord',
      politicalContext: 'Alliance de circonstance avec l’Allemagne, guerre contre l’URSS, recherche d’une sortie politique.',
      economicContext: 'Ressources limitées, contraintes logistiques, dépendances matérielles.',
      socialContext: 'Mobilisation d’une petite population dans une guerre longue.',
      culturalContext: 'Mémoire nationale de résistance et débat sur la place de la guerre dans l’identité finlandaise.',
      startYear: 1941,
      endYear: 1944,
      latitude: 61.92,
      longitude: 25.75,
      lastViewedAt: DateTime(2026, 7, 1, 14, 0),
      tags: ['stratégie', 'finlande', 'guerre de continuation'],
      aliases: ['stratégies finlandaises 1941-1944'],
      people: ['Carl Gustaf Emil Mannerheim'],
      places: ['Carélie', 'Finlande'],
      keywords: ['défense élastique', 'forêt', 'logistique', 'front finlandais'],
    ),
  ];

  final List<HistoryEvent> events = [
    const HistoryEvent(id: 'e-ecriture', topicId: 'naissance-ecriture', title: 'Premiers usages administratifs de l’écriture', description: 'Apparition de pratiques graphiques durables dans les milieux urbains et administratifs.', startYear: -3400, endYear: -3000),
    const HistoryEvent(id: 'e-hermocrate', topicId: 'hermocrate', title: 'Activité politique et militaire d’Hermocrate', description: 'Période approximative d’influence syracusaine pendant les conflits de Sicile.', startYear: -424, endYear: -407),
    const HistoryEvent(id: 'e-critias', topicId: 'critias', title: 'Régime des Trente à Athènes', description: 'Critias est associé au régime oligarchique installé après la défaite athénienne.', startYear: -404, endYear: -403),
    const HistoryEvent(id: 'e-lindisfarne', topicId: 'lindisfarne-raid', title: 'Raid de Lindisfarne', description: 'Attaque du monastère de Lindisfarne en Northumbrie.', startYear: 793, endYear: 793),
    const HistoryEvent(id: 'e-epee', topicId: 'epee-batarde', title: 'Diffusion des épées à une main et demie', description: 'Développement et usage d’armes longues polyvalentes dans la fin du Moyen Âge européen.', startYear: 1350, endYear: 1550),
    const HistoryEvent(id: 'e-grutlli', topicId: 'serment-grutlli', title: 'Période de vérification du serment du Grutlli', description: 'Topic conservé comme piste de recherche nécessitant identification exacte des sources.', startYear: 1000, endYear: 1262),
    const HistoryEvent(id: 'e-finlande', topicId: 'strategies-finlandaises-continuation', title: 'Guerre de Continuation', description: 'Adaptation stratégique finlandaise sur le front contre l’Union soviétique.', startYear: 1941, endYear: 1944),
  ];

  final List<HistoryNote> notes = [
    HistoryNote(id: 'n-ecriture-1', topicId: 'naissance-ecriture', title: 'Angle de départ', content: 'Ne pas réduire l’écriture à une invention unique : distinguer lieux, usages, supports et institutions.', updatedAt: DateTime(2026, 7, 1)),
    HistoryNote(id: 'n-hermocrate-1', topicId: 'hermocrate', title: 'Sources à contrôler', content: 'Identifier précisément les passages de Thucydide sur Syracuse et la Sicile.', updatedAt: DateTime(2026, 7, 1)),
    HistoryNote(id: 'n-critias-1', topicId: 'critias', title: 'Problème historiographique', content: 'Éviter de confondre Critias personnage historique et Critias personnage de dialogue philosophique.', updatedAt: DateTime(2026, 7, 1)),
    HistoryNote(id: 'n-lindisfarne-1', topicId: 'lindisfarne-raid', title: 'Mémoire de l’événement', content: 'Le statut de “début de l’âge viking” est surtout un repère historiographique commode.', updatedAt: DateTime(2026, 7, 1)),
    HistoryNote(id: 'n-finlande-1', topicId: 'strategies-finlandaises-continuation', title: 'Question politique', content: 'Comparer objectifs militaires, contraintes diplomatiques et mémoire nationale finlandaise.', updatedAt: DateTime(2026, 7, 1)),
  ];

  final List<HistorySource> sources = [
    const HistorySource(id: 's-ecriture-1', topicId: 'naissance-ecriture', title: 'The Invention of Cuneiform', author: 'Jean-Jacques Glassner', reference: 'Ouvrage moderne sur les origines de l’écriture cunéiforme'),
    const HistorySource(id: 's-hermocrate-1', topicId: 'hermocrate', title: 'Histoire de la guerre du Péloponnèse', author: 'Thucydide', reference: 'Source antique à exploiter pour Syracuse et la Sicile'),
    const HistorySource(id: 's-critias-1', topicId: 'critias', title: 'Helléniques', author: 'Xénophon', reference: 'Source antique pour le contexte politique athénien'),
    const HistorySource(id: 's-lindisfarne-1', topicId: 'lindisfarne-raid', title: 'Chronique anglo-saxonne', author: 'Anonyme', reference: 'Tradition annalistique pour les raids vikings'),
    const HistorySource(id: 's-epee-1', topicId: 'epee-batarde', title: 'Records of the Medieval Sword', author: 'Ewart Oakeshott', reference: 'Typologie et étude des épées médiévales'),
    const HistorySource(id: 's-grutlli-1', topicId: 'serment-grutlli', title: 'Source à identifier', author: 'À compléter', reference: 'Vérifier le terme, ses variantes et son contexte exact'),
    const HistorySource(id: 's-finlande-1', topicId: 'strategies-finlandaises-continuation', title: 'Finland at War: The Continuation and Lapland Wars', author: 'Vesa Nenye et al.', reference: 'Étude moderne sur le contexte militaire finlandais'),
  ];

  List<HistoryTopic> getRootTopics() => topics.where((topic) => topic.parentId == null).toList();
  List<HistoryTopic> getChildren(String parentId) => topics.where((topic) => topic.parentId == parentId).toList();
  HistoryTopic getTopic(String id) => topics.firstWhere((topic) => topic.id == id);
  HistoryTopic? maybeTopic(String id) { for (final t in topics) { if (t.id == id) return t; } return null; }
  List<HistoryEvent> getEventsByTopic(String topicId) => events.where((event) => event.topicId == topicId).toList();
  List<HistoryNote> getNotesByTopic(String topicId) => notes.where((note) => note.topicId == topicId).toList();
  List<HistorySource> getSourcesByTopic(String topicId) => sources.where((source) => source.topicId == topicId).toList();

  List<HistoryTopic> getParents(String topicId) {
    final parents = <HistoryTopic>[];
    var current = maybeTopic(topicId);
    while (current?.parentId != null) {
      final parent = maybeTopic(current!.parentId!);
      if (parent == null) break;
      parents.insert(0, parent);
      current = parent;
    }
    return parents;
  }

  int depthOf(String topicId) => getParents(topicId).length;

  List<HistoryTopic> getRecentTopics() {
    final copy = [...topics]..sort((a, b) => b.lastViewedAt.compareTo(a.lastViewedAt));
    return copy.take(10).toList();
  }

  List<HistoryTopic> getTopicsAtYear(int year, {bool rootsOnly = false}) {
    return topics.where((t) => (!rootsOnly || t.isRoot) && t.existsAt(year) && t.latitude != null && t.longitude != null).toList();
  }

  void markViewed(String id) {
    final index = topics.indexWhere((topic) => topic.id == id);
    if (index == -1) return;
    topics[index] = topics[index].copyWith(lastViewedAt: DateTime.now());
    notifyListeners();
  }

  void updateTopic(HistoryTopic updated) {
    final index = topics.indexWhere((topic) => topic.id == updated.id);
    if (index == -1) return;
    topics[index] = updated.copyWith(lastViewedAt: DateTime.now());
    notifyListeners();
  }

  String addTopicAdvanced({
    required String title,
    String? parentId,
    required TopicType type,
    required String summary,
    String description = '',
    String researchQuestion = '',
    String historiography = '',
    String methodology = '',
    String geographicScope = '',
    String politicalContext = '',
    String economicContext = '',
    String socialContext = '',
    String culturalContext = '',
    int? startYear,
    int? endYear,
    double? latitude,
    double? longitude,
    List<String> tags = const [],
    List<String> aliases = const [],
    List<String> people = const [],
    List<String> places = const [],
    List<String> keywords = const [],
    List<HistoryEvent> newEvents = const [],
    List<HistoryNote> newNotes = const [],
    List<HistorySource> newSources = const [],
  }) {
    final base = title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-').replaceAll(RegExp(r'^-|-$'), '');
    final id = '${base.isEmpty ? 'topic' : base}-${DateTime.now().millisecondsSinceEpoch}';
    topics.add(HistoryTopic(
      id: id,
      parentId: parentId,
      title: title.trim().isEmpty ? 'Nouveau topic' : title.trim(),
      type: type,
      summary: summary.trim().isEmpty ? 'Topic à documenter.' : summary.trim(),
      description: description,
      researchQuestion: researchQuestion,
      historiography: historiography,
      methodology: methodology,
      geographicScope: geographicScope,
      politicalContext: politicalContext,
      economicContext: economicContext,
      socialContext: socialContext,
      culturalContext: culturalContext,
      startYear: startYear,
      endYear: endYear,
      latitude: latitude,
      longitude: longitude,
      lastViewedAt: DateTime.now(),
      tags: tags,
      aliases: aliases,
      people: people,
      places: places,
      keywords: keywords,
    ));
    for (final e in newEvents) { events.add(HistoryEvent(id: '${e.id}-$id', topicId: id, title: e.title, description: e.description, startYear: e.startYear, endYear: e.endYear)); }
    for (final n in newNotes) { notes.add(HistoryNote(id: '${n.id}-$id', topicId: id, title: n.title, content: n.content, updatedAt: DateTime.now())); }
    for (final s in newSources) { sources.add(HistorySource(id: '${s.id}-$id', topicId: id, title: s.title, author: s.author, reference: s.reference)); }
    notifyListeners();
    return id;
  }

  void addTopic({required String title, String? parentId, required int startYear, int? endYear, double? latitude, double? longitude}) {
    addTopicAdvanced(title: title, parentId: parentId, type: TopicType.other, summary: 'Nouveau topic à documenter.', startYear: startYear, endYear: endYear, latitude: latitude, longitude: longitude, tags: const ['À compléter']);
  }

  void addSource(String topicId, String title, String author, String reference) {
    sources.add(HistorySource(id: 's-${DateTime.now().millisecondsSinceEpoch}', title: title, author: author, reference: reference, topicId: topicId));
    notifyListeners();
  }

  void addNote(String topicId, String title, String content) {
    notes.add(HistoryNote(id: 'n-${DateTime.now().millisecondsSinceEpoch}', topicId: topicId, title: title, content: content, updatedAt: DateTime.now()));
    notifyListeners();
  }

  void addEvent(String topicId, String title, String description, int startYear, int? endYear) {
    events.add(HistoryEvent(id: 'e-${DateTime.now().millisecondsSinceEpoch}', topicId: topicId, title: title, description: description, startYear: startYear, endYear: endYear));
    notifyListeners();
  }

  void deleteNote(String id) { notes.removeWhere((note) => note.id == id); notifyListeners(); }
  void deleteSource(String id) { sources.removeWhere((source) => source.id == id); notifyListeners(); }
  void deleteEvent(String id) { events.removeWhere((event) => event.id == id); notifyListeners(); }

  void deleteTopic(String id) {
    final idsToDelete = <String>{id};
    bool changed = true;
    while (changed) {
      changed = false;
      for (final topic in topics) {
        if (topic.parentId != null && idsToDelete.contains(topic.parentId) && idsToDelete.add(topic.id)) changed = true;
      }
    }
    topics.removeWhere((topic) => idsToDelete.contains(topic.id));
    events.removeWhere((event) => idsToDelete.contains(event.topicId));
    notes.removeWhere((note) => idsToDelete.contains(note.topicId));
    sources.removeWhere((source) => idsToDelete.contains(source.topicId));
    notifyListeners();
  }

  List<HistoryTopic> searchTopics(String query, {TopicType? type, int? from, int? to, bool rootsOnly = false, String sort = 'recent'}) {
    final normalized = query.toLowerCase().trim();
    final result = topics.where((topic) {
      final haystack = [topic.title, topic.summary, topic.description, topic.researchQuestion, ...topic.tags, ...topic.aliases, ...topic.people, ...topic.places, ...topic.keywords].join(' ').toLowerCase();
      final textOk = normalized.isEmpty || haystack.contains(normalized);
      final typeOk = type == null || topic.type == type;
      final rootOk = !rootsOnly || topic.isRoot;
      final fromOk = from == null || topic.endYear == null || topic.endYear! >= from;
      final toOk = to == null || topic.startYear == null || topic.startYear! <= to;
      return textOk && typeOk && rootOk && fromOk && toOk;
    }).toList();
    result.sort((a, b) {
      switch (sort) {
        case 'az': return a.title.compareTo(b.title);
        case 'oldest': return (a.startYear ?? 999999).compareTo(b.startYear ?? 999999);
        default: return b.lastViewedAt.compareTo(a.lastViewedAt);
      }
    });
    return result;
  }
}
