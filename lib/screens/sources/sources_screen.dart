import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SourcesScreen extends StatelessWidget {
  const SourcesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sources déplacées')),
      body: Center(
        child: FilledButton.icon(
          onPressed: () => context.go('/search'),
          icon: const Icon(Icons.search),
          label: const Text('Les sources sont maintenant dans chaque topic'),
        ),
      ),
    );
  }
}
