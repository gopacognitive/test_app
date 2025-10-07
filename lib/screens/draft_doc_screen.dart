import 'package:flutter/material.dart';
import '../widgets/folder_tile.dart';

class DraftDocScreen extends StatelessWidget {
  static const route = '/draft-doc';
  const DraftDocScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final drafted = ListTile(
      leading: const Icon(Icons.description_outlined),
      title: const Text('Non-Disclosure Agreement'),
      subtitle: const Text('Created on Aug 25'),
      trailing: FilledButton.tonal(onPressed: () {}, child: const Text('Open')),
    );

    return Scaffold(
      appBar: AppBar(leading: const BackButton(), title: const Text('Draft Legal Document')),
      floatingActionButton: FloatingActionButton(onPressed: () {}, child: const Icon(Icons.add)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: 'Search documents', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
          ),
          const SizedBox(height: 16),
          const Text('Folders', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          const Row(children: [FolderTile(name: 'Contracts'), SizedBox(width: 24), FolderTile(name: 'Agreements')]),
          const SizedBox(height: 24),
          const Text('Previously drafted', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          drafted,
        ],
      ),
    );
  }
}
