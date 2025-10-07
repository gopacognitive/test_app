import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/my_cases_screen.dart';
import '../screens/draft_doc_screen.dart';
import '../screens/support_screen.dart';
import '../screens/profile_screen.dart';

class RootTabs extends StatefulWidget {
  const RootTabs({super.key});
  @override
  State<RootTabs> createState() => _RootTabsState();
}

class _RootTabsState extends State<RootTabs> {
  int index = 0;
  final screens = const [
    HomeScreen(),
    MyCasesScreen(),
    DraftDocScreen(),
    SupportScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.folder_special_outlined), label: 'My Cases'),
          NavigationDestination(icon: Icon(Icons.description_outlined), label: 'Documents'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Support'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
