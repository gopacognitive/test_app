import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'shell/root_tabs.dart';
import 'screens/chat_screen.dart';
import 'screens/case_details_screen.dart';
import 'screens/background_check_screen.dart';
import 'screens/draft_doc_screen.dart';
import 'screens/upload_doc_screen.dart';

void main() => runApp(const LegalAssistantApp());

class LegalAssistantApp extends StatelessWidget {
  const LegalAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Legal Assistant',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: const RootTabs(),
      routes: {
        ChatScreen.route: (_) => const ChatScreen(),
        CaseDetailsScreen.route: (_) => const CaseDetailsScreen(),
        BackgroundCheckScreen.route: (_) => const BackgroundCheckScreen(),
        DraftDocScreen.route: (_) => const DraftDocScreen(),
        UploadDocScreen.route: (_) => const UploadDocScreen(),
      },
    );
  }
}
