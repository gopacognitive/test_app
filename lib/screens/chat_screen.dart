import 'package:flutter/material.dart';
import '../widgets/chat_bubble.dart';
import 'case_details_screen.dart';
import 'background_check_screen.dart';
import 'draft_doc_screen.dart';

class ChatScreen extends StatefulWidget {
  static const route = '/chat';
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class ChatMessage { final String text; final bool isUser; ChatMessage(this.text, this.isUser); }

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final messages = <ChatMessage>[ChatMessage('Hello! How can I assist you today?', false)];
  final quickReplies = const ['Book a consultation','Check case status','Run background check','Draft a document'];

  void send(String text) {
    if (text.trim().isEmpty) return;
    setState(() => messages.add(ChatMessage(text.trim(), true)));
    controller.clear();

    Future.delayed(const Duration(milliseconds: 250), () {
      final t = text.toLowerCase();
      if (t.contains('case')) {
        setState(() => messages.add(ChatMessage("Here is the latest update on your case.\n\nCase ID: ABC-1234\nStatus: Under Review\nLast updated 2 days ago.", false)));
        Navigator.pushNamed(context, CaseDetailsScreen.route);
      } else if (t.contains('background')) {
        Navigator.pushNamed(context, BackgroundCheckScreen.route);
      } else if (t.contains('draft')) {
        Navigator.pushNamed(context, DraftDocScreen.route);
      } else {
        setState(() => messages.add(ChatMessage("I can help with:\n• Check case status\n• Run background check\n• Draft a legal document\n• Upload a document", false)));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Row(children: [Icon(Icons.scale), SizedBox(width: 8), Text('Assistant')]), actions: const [Padding(padding: EdgeInsets.only(right:12), child: Icon(Icons.menu))]),
      body: Column(
        children: [
          if (messages.length <= 2)
            SizedBox(
              height: 48,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                scrollDirection: Axis.horizontal,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemCount: quickReplies.length,
                itemBuilder: (_, i) => ActionChip(label: Text(quickReplies[i]), onPressed: () => send(quickReplies[i])),
              ),
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (_, i) => ChatBubble(text: messages[i].text, isUser: messages[i].isUser),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: 'Send a message...',
                        filled: true,
                        fillColor: Theme.of(context).colorScheme.surface,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                      onSubmitted: send,
                    ),
                  ),
                  const SizedBox(width: 8),
                  FloatingActionButton.small(onPressed: () => send(controller.text), child: const Icon(Icons.send_rounded)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
