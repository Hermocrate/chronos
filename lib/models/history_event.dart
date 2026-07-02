class HistoryEvent {
  final String id;
  final String topicId;
  final String title;
  final String description;
  final int startYear;
  final int? endYear;
  final List<String> linkedTopicIds;

  const HistoryEvent({
    required this.id,
    required this.topicId,
    required this.title,
    required this.description,
    required this.startYear,
    this.endYear,
    this.linkedTopicIds = const [],
  });
}
