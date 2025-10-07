import 'package:flutter/material.dart';

class GuideCard extends StatelessWidget {
  final String title;
  final IconData icon;
  const GuideCard({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.black12), color: Colors.white),
      padding: const EdgeInsets.all(16),
      child: Row(children: [
        Icon(icon), const SizedBox(width: 12),
        Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600))),
        const Icon(Icons.chevron_right),
      ]),
    );
  }
}
