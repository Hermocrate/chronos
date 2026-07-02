import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TopicsScreen extends StatelessWidget {
  const TopicsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Topics déplacés')),
      body: Center(
        child: FilledButton.icon(
          onPressed: () => context.go('/search'),
          icon: const Icon(Icons.manage_search),
          label: const Text('Recherche & gestion des topics'),
        ),
      ),
    );
  }
}
