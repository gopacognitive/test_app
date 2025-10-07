import 'package:flutter/material.dart';
import 'chat_screen.dart';

class MyCasesScreen extends StatelessWidget {
  const MyCasesScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('My Cases')),
    body: Center(child: ElevatedButton.icon(
      onPressed: ()=>Navigator.pushNamed(context, ChatScreen.route),
      icon: const Icon(Icons.chat_bubble_outline), label: const Text('Open Assistant'))),
  );
}
