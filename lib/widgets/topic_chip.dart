import 'package:flutter/material.dart';
import '../models/history_topic.dart';

class TopicChip extends StatelessWidget {
  final HistoryTopic topic;
  const TopicChip({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: const Icon(Icons.label_outline, size: 18),
      label: Text(topic.title),
      side: BorderSide(color: Theme.of(context).colorScheme.primary.withOpacity(.2)),
    );
  }
}
