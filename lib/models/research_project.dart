const Object _unset = Object();

class ResearchProject {
  final String id;
  final String? topicId;
  final String topicTitle;
  final String title;
  final String question;
  final String hypothesis;
  final String plan;
  final String grid;
  final String journal;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ResearchProject({
    required this.id,
    required this.topicId,
    required this.topicTitle,
    required this.title,
    required this.question,
    required this.hypothesis,
    required this.plan,
    required this.grid,
    required this.journal,
    required this.createdAt,
    required this.updatedAt,
  });

  ResearchProject copyWith({
    String? id,
    Object? topicId = _unset,
    String? topicTitle,
    String? title,
    String? question,
    String? hypothesis,
    String? plan,
    String? grid,
    String? journal,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ResearchProject(
        id: id ?? this.id,
        topicId: topicId == _unset ? this.topicId : topicId as String?,
        topicTitle: topicTitle ?? this.topicTitle,
        title: title ?? this.title,
        question: question ?? this.question,
        hypothesis: hypothesis ?? this.hypothesis,
        plan: plan ?? this.plan,
        grid: grid ?? this.grid,
        journal: journal ?? this.journal,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
