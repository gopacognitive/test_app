import 'package:flutter/material.dart';

class CaseDetailsScreen extends StatelessWidget {
  static const route = '/case';
  const CaseDetailsScreen({super.key});

  Widget _timelineItem(String title, String subtitle, {bool active = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(children: [
          Container(width: 12, height: 12, decoration: BoxDecoration(color: active ? Colors.green : Colors.grey.shade400, shape: BoxShape.circle)),
          Container(width: 2, height: 38, color: Colors.grey.shade400),
        ]),
        const SizedBox(width: 12),
        Expanded(child: Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(subtitle, style: TextStyle(color: Colors.grey.shade700)),
          ]),
        )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(20)),
      child: const Text('Under Review', style: TextStyle(fontWeight: FontWeight.w600)),
    );

    return Scaffold(
      appBar: AppBar(leading: const BackButton(), title: const Text('Case Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(children: const [Icon(Icons.scale), SizedBox(width: 10), Text('Case ID: ABC-1234', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700))]),
          const SizedBox(height: 8),
          pill,
          const SizedBox(height: 16),
          _timelineItem('Status', 'In Progress', active: true),
          Card(
            elevation: 0, color: Colors.grey.shade100, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: const Padding(padding: EdgeInsets.all(16.0), child: Text('Here is the latest update on your case.')),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: () {}, child: const Text('Message Lawyer')),
        ],
      ),
    );
  }
}
