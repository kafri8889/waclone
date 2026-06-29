import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waclone/screens/call_screen.dart';
import 'package:waclone/screens/chat/chat_provider.dart';
import 'package:waclone/screens/chat/chat_screen.dart';
import 'package:waclone/screens/comunities_screen.dart';
import 'package:waclone/screens/update_screen.dart';
import 'package:waclone/utils/color.dart';
import 'package:waclone/screens/detail_chat/detail_chat_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ChatProvider()),
        ChangeNotifierProvider(create: (context) => DetailChatProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp Clone',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundColor,
          surfaceTintColor: AppColors.backgroundColor,
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: AppColors.backgroundColor,
          indicatorColor: AppColors.tealGreenDark,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          foregroundColor: AppColors.backgroundColor,
          backgroundColor: AppColors.green,
        ),
      ),
      home: const MyHomePage(title: 'WhatsApp Clone'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final PageController pageController = PageController(initialPage: 0);
  int selectedScreen = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pageController,
        onPageChanged: (value) {
          setState(() {
            selectedScreen = value;
          });
        },
        children: [
          const ChatScreen(),
          const UpdateScreen(),
          const CallScreen(),
          const ComunitiesScreen(),
        ],
      ),
      // Bottom Navigation
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedScreen,
        onDestinationSelected: (value) {
          setState(() {
            selectedScreen = value;
          });
          pageController.jumpToPage(value);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.chat),
            selectedIcon: const Icon(
              Icons.chat,
              color: AppColors.tealGreenDark,
            ),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: const Icon(Icons.update),
            selectedIcon: const Icon(
              Icons.update,
              color: AppColors.tealGreenDark,
            ),
            label: 'Updates',
          ),
          NavigationDestination(
            icon: const Icon(Icons.call),
            selectedIcon: const Icon(
              Icons.call,
              color: AppColors.tealGreenDark,
            ),
            label: 'Calls',
          ),
          NavigationDestination(
            icon: const Icon(Icons.groups),
            selectedIcon: const Icon(
              Icons.people_alt,
              color: AppColors.tealGreenDark,
            ),
            label: 'Communities',
          ),
        ],
      ),
    );
  }
}
