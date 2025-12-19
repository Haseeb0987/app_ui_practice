import 'package:app_ui_practice/screens/NotificationScreen.dart';
import 'package:app_ui_practice/screens/ProfileScreen.dart';
import 'package:app_ui_practice/screens/SearchScreen.dart';
import 'package:app_ui_practice/screens/chatbot/ChatBotScreen.dart';
import 'package:app_ui_practice/screens/settings/SettingsScreen.dart';
import 'package:flutter/material.dart';
import '../../utils/AppColors.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 2; // default Home selected

  final List<String> _titles = [
    "Notifications",
    "Search",
    "Home",
    "Reports",
    "Profile",
  ];

  final List<Widget> _screens = [
    NotificationScreen(),
    SearchScreen(),
    const Center(child: Text("Home UI coming soon")),
    const Center(child: Text("Reports UI coming soon")),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,

      // ✅ AppBar stays same
      appBar: AppBar(
        backgroundColor: AppColors.secondary,
        elevation: 0,
        title: Text(
          _titles[_currentIndex],
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
            icon: Icon(Icons.menu_rounded, color: AppColors.primary, size: 28),
          ),
        ],
      ),

      // ✅ FIXED — now actually loads screens
      body: SafeArea(child: _screens[_currentIndex]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // CustomSnackBar.show(
          //   context,
          //   "Chat feature coming soon!",
          //   SnackBarType.warning,
          // );
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ChatBotScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.chat_rounded, color: Colors.white, size: 28),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),

        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.secondary,
        elevation: 10,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.primary.withOpacity(0.4),
        showSelectedLabels: false,
        showUnselectedLabels: false,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none_rounded),
            label: "",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_rounded),
            label: "",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: ""),
        ],
      ),
    );
  }
}
