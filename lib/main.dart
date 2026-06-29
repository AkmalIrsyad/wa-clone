import 'package:flutter/material.dart';
import 'package:wa_clone/screens/call_screen.dart';
import 'package:wa_clone/screens/chat/chat_screen.dart';
import 'package:wa_clone/screens/comunities_screen.dart';
import 'package:wa_clone/screens/update_screen.dart';
import 'package:wa_clone/utils/color.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp Clone',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.backgroundColor,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.backgroundColor,
          surfaceTintColor: AppColors.backgroundColor,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: AppColors.backgroundColor,
          indicatorColor: AppColors.tealGreenDark,
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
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
          ChatScreen(),
          UpdateScreen(),
          CallScreen(),
          ComunitiesScreen(),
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
            icon: Icon(Icons.chat),
            selectedIcon: Icon(Icons.chat, color: AppColors.tealGreenDark),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: Icon(Icons.update),
            selectedIcon: Icon(Icons.update, color: AppColors.tealGreenDark),
            label: 'Updates',
          ),
          NavigationDestination(
            icon: Icon(Icons.call),
            selectedIcon: Icon(Icons.call, color: AppColors.tealGreenDark),
            label: 'Calls',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups),
            selectedIcon: Icon(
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
