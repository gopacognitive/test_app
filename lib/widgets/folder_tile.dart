import 'package:flutter/material.dart';

class FolderTile extends StatelessWidget {
  final String name;
  const FolderTile({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        width: 64, height: 48,
        decoration: BoxDecoration(border: Border.all(color: Colors.black12), borderRadius: BorderRadius.circular(8)),
        child: const Icon(Icons.folder_open),
      ),
      const SizedBox(height: 6),
      Text(name),
    ]);
  }
}
