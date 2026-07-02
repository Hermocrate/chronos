import 'package:go_router/go_router.dart';
import '../../screens/compare/compare_screen.dart';
import '../../screens/create_topic/create_topic_screen.dart';
import '../../screens/dashboard/dashboard_screen.dart';
import '../../screens/lab/lab_screen.dart';
import '../../screens/lab/research_detail_screen.dart';
import '../../screens/search/search_screen.dart';
import '../../screens/timeline/timeline_screen.dart';
import '../../screens/topic_detail/topic_detail_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const DashboardScreen()),
    GoRoute(path: '/timeline', builder: (context, state) => const TimelineScreen()),
    GoRoute(path: '/search', builder: (context, state) => const SearchScreen()),
    GoRoute(path: '/create', builder: (context, state) {
      final year = int.tryParse(state.uri.queryParameters['year'] ?? '');
      final parent = state.uri.queryParameters['parent'];
      return CreateTopicScreen(initialYear: year, parentId: parent);
    }),
    GoRoute(path: '/compare', builder: (context, state) => const CompareScreen()),
    GoRoute(path: '/lab', builder: (context, state) => const LabScreen()),
    GoRoute(path: '/lab/:id', builder: (context, state) => ResearchDetailScreen(researchId: state.pathParameters['id']!)),
    GoRoute(path: '/topic/:id', builder: (context, state) => TopicDetailScreen(topicId: state.pathParameters['id']!)),
  ],
);
