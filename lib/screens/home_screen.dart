import 'package:flutter/material.dart';
import '../widgets/action_tile.dart';
import '../widgets/guide_card.dart';
import 'chat_screen.dart';
import 'draft_doc_screen.dart';
import 'upload_doc_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          title: Row(children: [
            Icon(Icons.scale, color: color), const SizedBox(width: 8),
            const Text('Your trusted legal partner')
          ]),
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(6),
            child: Padding(
              padding: EdgeInsets.only(bottom: 12.0),
              child: Text('in minutes', style: TextStyle(fontSize: 12)),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverToBoxAdapter(
            child: GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.2,
              ),
              children: [
                ActionTile(
                  icon: Icons.article_outlined,
                  title: 'Draft a Legal Document',
                  onTap: () => Navigator.pushNamed(context, DraftDocScreen.route),
                ),
                ActionTile(
                  icon: Icons.search_outlined,
                  title: 'Find Legal Help',
                  onTap: () => Navigator.pushNamed(context, ChatScreen.route),
                ),
                ActionTile(
                  icon: Icons.calendar_month_outlined,
                  title: 'Schedule a Consultation',
                  onTap: () => Navigator.pushNamed(context, ChatScreen.route),
                ),
                ActionTile(
                  icon: Icons.file_upload_outlined,
                  title: 'Upload Document',
                  onTap: () => Navigator.pushNamed(context, UploadDocScreen.route),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Helpful Guides', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                SizedBox(height: 12),
                GuideCard(title: 'Creating a Will', icon: Icons.checklist_rtl),
                SizedBox(height: 10),
                GuideCard(title: 'Starting a Business', icon: Icons.handshake_outlined),
                SizedBox(height: 10),
                GuideCard(title: 'Understanding Contracts', icon: Icons.house_outlined),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
