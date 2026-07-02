import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/history_topic.dart';
import '../../services/mock_history_repository.dart';
import '../../widgets/app_shell.dart';

class TimelineScreen extends StatefulWidget {
  const TimelineScreen({super.key});
  @override State<TimelineScreen> createState() => _TimelineScreenState();
}

class _TimelineScreenState extends State<TimelineScreen> {
  final repo = MockHistoryRepository();
  final controller = TransformationController();
  String query = '';
  int selectedYear = 0;
  static const minYear = -4000;
  static final maxYear = DateTime.now().year;

  @override
  Widget build(BuildContext context) {
    return AppShell(
      selectedIndex: 1,
      child: SafeArea(
        child: AnimatedBuilder(
          animation: repo,
          builder: (context, _) {
            final topics = repo.topics.where((t) {
              final q = query.trim().toLowerCase();
              if (q.isEmpty) return true;
              return [t.title, t.summary, ...t.tags, ...t.keywords, ...t.places].join(' ').toLowerCase().contains(q);
            }).toList()
              ..sort((a, b) {
                final c = (a.startYear ?? 0).compareTo(b.startYear ?? 0);
                if (c != 0) return c;
                return repo.depthOf(a.id).compareTo(repo.depthOf(b.id));
              });

            return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 24, 28, 10),
                child: Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Frise chronologique', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
                  ])),
                  FilledButton.icon(onPressed: () => context.go('/create'), icon: const Icon(Icons.add), label: const Text('Créer un topic')),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(children: [
                      Expanded(child: TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Filtrer tous les topics sur la frise...'), onChanged: (v) => setState(() => query = v))),
                      const SizedBox(width: 12),
                      IconButton(tooltip: 'Dézoomer', onPressed: () => controller.value = Matrix4.identity()..scale(0.75), icon: const Icon(Icons.zoom_out)),
                      IconButton(tooltip: 'Zoomer', onPressed: () => controller.value = Matrix4.identity()..scale(1.7), icon: const Icon(Icons.zoom_in)),
                      SizedBox(width: 260, child: Slider(value: selectedYear.toDouble(), min: minYear.toDouble(), max: maxYear.toDouble(), divisions: maxYear - minYear, label: '$selectedYear', onChanged: (v) => setState(() => selectedYear = v.round()))),
                      SizedBox(width: 70, child: Text('$selectedYear', style: const TextStyle(fontWeight: FontWeight.w900))),
                    ]),
                  ),
                ),
              ),
              Expanded(
                child: LayoutBuilder(builder: (context, c) {
                  final width = math.max(c.maxWidth * 3.2, 5200.0);
                  final height = math.max(c.maxHeight, _estimatedHeight(topics));
                  return InteractiveViewer(
                    transformationController: controller,
                    minScale: .28,
                    maxScale: 5,
                    constrained: false,
                    child: SizedBox(
                      width: width,
                      height: height,
                      child: _TimelineCanvas(
                        width: width,
                        height: height,
                        topics: topics,
                        repo: repo,
                        selectedYear: selectedYear,
                        onTopicTap: (topic) => context.go('/topic/${topic.id}'),
                      ),
                    ),
                  );
                }),
              ),
            ]);
          },
        ),
      ),
    );
  }

  double _estimatedHeight(List<HistoryTopic> topics) {
    final counts = <int, int>{};
    for (final topic in topics) {
      final century = ((topic.startYear ?? 0) / 100).floor() * 100;
      counts[century] = (counts[century] ?? 0) + 1;
    }
    final maxLane = counts.values.isEmpty ? 1 : counts.values.reduce(math.max);
    return 340 + math.max(maxLane, (topics.length / 3).ceil()) * 118.0;
  }
}

class _TimelineCanvas extends StatelessWidget {
  final double width;
  final double height;
  final List<HistoryTopic> topics;
  final MockHistoryRepository repo;
  final int selectedYear;
  final ValueChanged<HistoryTopic> onTopicTap;
  const _TimelineCanvas({required this.width, required this.height, required this.topics, required this.repo, required this.selectedYear, required this.onTopicTap});

  static const minYear = -4000;
  static final maxYear = DateTime.now().year;
  double xForYear(int year) => ((year - minYear) / (maxYear - minYear)) * width;

  @override
  Widget build(BuildContext context) {
    final centuryLaneCounts = <int, int>{};
    final laneByTopic = <String, int>{};
    final laneRightEdges = <double>[];
    final orderedTopics = [...topics]..sort((a, b) {
      final byYear = (a.startYear ?? 0).compareTo(b.startYear ?? 0);
      if (byYear != 0) return byYear;
      return repo.depthOf(a.id).compareTo(repo.depthOf(b.id));
    });

    for (final topic in orderedTopics) {
      final century = ((topic.startYear ?? 0) / 100).floor() * 100;
      centuryLaneCounts[century] = (centuryLaneCounts[century] ?? 0) + 1;

      final startYear = topic.startYear ?? 0;
      final endYear = topic.endYear ?? topic.startYear ?? startYear;
      final startX = xForYear(startYear);
      final endX = xForYear(endYear);
      final rawWidth = (endX - startX).abs();
      final cardWidth = math.max(150.0, rawWidth).clamp(150.0, 700.0).toDouble();
      final left = startX.clamp(0.0, width - cardWidth - 24).toDouble();
      final right = left + cardWidth + 28;

      var lane = 0;
      while (lane < laneRightEdges.length && laneRightEdges[lane] > left) {
        lane++;
      }
      if (lane == laneRightEdges.length) {
        laneRightEdges.add(right);
      } else {
        laneRightEdges[lane] = right;
      }
      laneByTopic[topic.id] = lane;
    }

    return Stack(children: [
      Positioned.fill(child: CustomPaint(painter: _TimelinePainter(selectedYear: selectedYear, width: width, clusters: centuryLaneCounts))),
      ...topics.map((topic) {
        final depth = repo.depthOf(topic.id);
        final startYear = topic.startYear ?? 0;
        final endYear = topic.endYear ?? topic.startYear ?? startYear;
        final startX = xForYear(startYear);
        final endX = xForYear(endYear);
        final lane = laneByTopic[topic.id] ?? 0;
        final y = 128.0 + lane * 118;
        final rawWidth = (endX - startX).abs();
        final cardWidth = math.max(150.0, rawWidth).clamp(150.0, 700.0).toDouble();
        final left = startX.clamp(0.0, width - cardWidth - 24).toDouble();
        final color = _depthColor(context, depth);
        return Positioned(
          left: left,
          top: y,
          child: InkWell(
            onTap: () => onTopicTap(topic),
            borderRadius: BorderRadius.circular(18),
            child: Container(
              width: cardWidth,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: color.withOpacity(.38), width: topic.parentId == null ? 2 : 1),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(.08), blurRadius: 14, offset: const Offset(0, 8))],
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(topic.parentId == null ? Icons.public : Icons.subdirectory_arrow_right, size: 16, color: color),
                  const SizedBox(width: 6),
                  Expanded(child: Text(topic.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900))),
                ]),
                const SizedBox(height: 6),
                Container(height: 7, decoration: BoxDecoration(color: color.withOpacity(.18), borderRadius: BorderRadius.circular(99)), child: Align(alignment: Alignment.centerLeft, child: FractionallySizedBox(widthFactor: rawWidth <= 0 ? .18 : 1, child: Container(decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(99)))))),
                const SizedBox(height: 6),
                Text(topic.periodLabel, style: TextStyle(color: color, fontWeight: FontWeight.w800)),
              ]),
            ),
          ),
        );
      }),
      Positioned(
        right: 30,
        top: 28,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Text('${topics.length} topics affichés\nLargeur = durée historique\nMinimum visible pour une date unique', style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
        ),
      ),
    ]);
  }

  Color _depthColor(BuildContext context, int depth) {
    final scheme = Theme.of(context).colorScheme;
    if (depth == 0) return scheme.primary;
    if (depth == 1) return scheme.tertiary;
    if (depth == 2) return scheme.secondary;
    return scheme.error;
  }
}

class _TimelinePainter extends CustomPainter {
  final int selectedYear;
  final double width;
  final Map<int, int> clusters;
  _TimelinePainter({required this.selectedYear, required this.width, required this.clusters});
  static const minYear = -4000;
  static final maxYear = DateTime.now().year;
  double xForYear(int year) => ((year - minYear) / (maxYear - minYear)) * width;

  @override
  void paint(Canvas canvas, Size size) {
    final axis = Paint()
      ..shader = const LinearGradient(colors: [Color(0xFF4C1D95), Color(0xFF0F766E)]).createShader(Rect.fromLTWH(0, 0, width, 80))
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    final grid = Paint()..color = Colors.black.withOpacity(.08)..strokeWidth = 1;
    const axisY = 90.0;
    canvas.drawLine(Offset(0, axisY), Offset(width, axisY), axis);
    for (int year = minYear; year <= maxYear; year += 100) {
      final x = xForYear(year);
      canvas.drawLine(Offset(x, 50), Offset(x, size.height), grid);
      if (year % 500 == 0) {
        final tp = TextPainter(text: TextSpan(text: '$year', style: const TextStyle(color: Color(0xFF334155), fontWeight: FontWeight.bold)), textDirection: TextDirection.ltr)..layout();
        tp.paint(canvas, Offset(x + 6, 54));
      }
    }
    for (final e in clusters.entries) {
      final x = xForYear(e.key);
      final h = math.min(72.0, 10.0 + e.value * 8);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x - 8, axisY - h - 8, 16, h), const Radius.circular(8)), Paint()..color = const Color(0xFF0F766E).withOpacity(.35));
    }
    final sx = xForYear(selectedYear);
    canvas.drawLine(Offset(sx, 28), Offset(sx, size.height), Paint()..color = const Color(0xFFDC2626)..strokeWidth = 3);
  }

  @override
  bool shouldRepaint(covariant _TimelinePainter oldDelegate) => oldDelegate.selectedYear != selectedYear || oldDelegate.width != width || oldDelegate.clusters != clusters;
}
