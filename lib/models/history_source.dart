class HistorySource {
  final String id;
  final String title;
  final String author;
  final String reference;
  final String? url;
  final String? topicId;

  const HistorySource({
    required this.id,
    required this.title,
    required this.author,
    required this.reference,
    this.url,
    this.topicId,
  });
}
