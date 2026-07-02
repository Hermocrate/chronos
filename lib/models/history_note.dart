class HistoryNote {
  final String id;
  final String topicId;
  final String title;
  final String content;
  final DateTime updatedAt;

  const HistoryNote({
    required this.id,
    required this.topicId,
    required this.title,
    required this.content,
    required this.updatedAt,
  });
}
