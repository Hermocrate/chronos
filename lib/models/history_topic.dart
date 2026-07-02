enum TopicType { civilization, empire, person, event, economy, culture, place, source, military, religion, technology, institution, concept, other }


class HistoryTopic {
  final String id;
  final String? parentId;
  final String title;
  final TopicType type;
  final String summary;
  final String description;
  final String researchQuestion;
  final String historiography;
  final String methodology;
  final String geographicScope;
  final String politicalContext;
  final String economicContext;
  final String socialContext;
  final String culturalContext;
  final int? startYear;
  final int? endYear;
  final double? latitude;
  final double? longitude;
  final DateTime lastViewedAt;
  final List<String> tags;
  final List<String> aliases;
  final List<String> people;
  final List<String> places;
  final List<String> keywords;

  const HistoryTopic({
    required this.id,
    this.parentId,
    required this.title,
    required this.type,
    required this.summary,
    this.description = '',
    this.researchQuestion = '',
    this.historiography = '',
    this.methodology = '',
    this.geographicScope = '',
    this.politicalContext = '',
    this.economicContext = '',
    this.socialContext = '',
    this.culturalContext = '',
    this.startYear,
    this.endYear,
    this.latitude,
    this.longitude,
    required this.lastViewedAt,
    this.tags = const [],
    this.aliases = const [],
    this.people = const [],
    this.places = const [],
    this.keywords = const [],
  });

  bool get isRoot => parentId == null;

  bool existsAt(int year) {
    final startOk = startYear == null || year >= startYear!;
    final endOk = endYear == null || year <= endYear!;
    return startOk && endOk;
  }

  String get periodLabel => '${startYear ?? '?'} → ${endYear ?? '...'}';

  HistoryTopic copyWith({
    String? id,
    String? parentId,
    String? title,
    TopicType? type,
    String? summary,
    String? description,
    String? researchQuestion,
    String? historiography,
    String? methodology,
    String? geographicScope,
    String? politicalContext,
    String? economicContext,
    String? socialContext,
    String? culturalContext,
    int? startYear,
    int? endYear,
    double? latitude,
    double? longitude,
    DateTime? lastViewedAt,
    List<String>? tags,
    List<String>? aliases,
    List<String>? people,
    List<String>? places,
    List<String>? keywords,
  }) {
    return HistoryTopic(
      id: id ?? this.id,
      parentId: parentId ?? this.parentId,
      title: title ?? this.title,
      type: type ?? this.type,
      summary: summary ?? this.summary,
      description: description ?? this.description,
      researchQuestion: researchQuestion ?? this.researchQuestion,
      historiography: historiography ?? this.historiography,
      methodology: methodology ?? this.methodology,
      geographicScope: geographicScope ?? this.geographicScope,
      politicalContext: politicalContext ?? this.politicalContext,
      economicContext: economicContext ?? this.economicContext,
      socialContext: socialContext ?? this.socialContext,
      culturalContext: culturalContext ?? this.culturalContext,
      startYear: startYear ?? this.startYear,
      endYear: endYear ?? this.endYear,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      lastViewedAt: lastViewedAt ?? this.lastViewedAt,
      tags: tags ?? this.tags,
      aliases: aliases ?? this.aliases,
      people: people ?? this.people,
      places: places ?? this.places,
      keywords: keywords ?? this.keywords,
    );
  }
}
