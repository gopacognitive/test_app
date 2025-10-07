import 'package:flutter/material.dart';

class UploadDocScreen extends StatelessWidget {
  static const route = '/upload';
  const UploadDocScreen({super.key});

  Widget _docRow(String name, String date) => ListTile(
        leading: const Icon(Icons.insert_drive_file_outlined),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('Uploaded on $date'),
        trailing: IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const BackButton(), title: const Text('Upload document')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('Select a document to upload'),
                const SizedBox(height: 12),
                _docRow('NDA-Client.pdf', 'Aug 25'),
                const Divider(height: 0),
                _docRow('Agreement.docx', 'Aug 21'),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  const Expanded(child: TextField(decoration: InputDecoration(hintText: 'Send a message…', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(24))), contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14)))),
                  const SizedBox(width: 8),
                  FloatingActionButton.small(onPressed: () {}, child: const Icon(Icons.send)),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(onPressed: () {}, icon: const Icon(Icons.file_upload_outlined), label: const Text('Upload file')),
    );
  }
}
