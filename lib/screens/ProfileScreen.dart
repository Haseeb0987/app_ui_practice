import 'package:flutter/material.dart';
import '../../utils/AppColors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            // /// ✅ UPGRADE BUTTON
            // Align(
            //   alignment: Alignment.centerLeft,
            //   child: Container(
            //     padding: const EdgeInsets.symmetric(
            //       horizontal: 18,
            //       vertical: 8,
            //     ),
            //     decoration: BoxDecoration(
            //       color: Colors.greenAccent.shade100,
            //       borderRadius: BorderRadius.circular(30),
            //     ),
            //     child: const Row(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         Icon(Icons.bolt_rounded, size: 18),
            //         SizedBox(width: 6),
            //         Text(
            //           "Upgrade",
            //           style: TextStyle(fontWeight: FontWeight.w600),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),

            // const SizedBox(height: 20),

            /// ✅ PROFILE IMAGE
            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),

            const SizedBox(height: 12),

            /// ✅ NAME + EDIT
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Haseeb UI Hassan",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(Icons.edit, size: 18, color: AppColors.primary),
              ],
            ),

            const SizedBox(height: 6),

            Text(
              "Add your bio now!",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),

            const SizedBox(height: 20),

            /// ✅ STATS ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _statItem("4", "Remixes"),
                _statItem("134", "Likes"),
                _statItem("17", "Fans"),
                _statItem("89", "Favorites"),
              ],
            ),

            const SizedBox(height: 30),

            /// ✅ TABS (ALL / PUBLIC / PRIVATE / FAVORITES)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _tabItem("All", true),
                _tabItemIcon(Icons.language_rounded),
                _tabItemIcon(Icons.lock_outline_rounded),
                _tabItemIcon(Icons.favorite_border_rounded),
              ],
            ),

            const SizedBox(height: 20),

            /// ✅ CONTENT PREVIEW (placeholder)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 300,
                color: Colors.grey.shade200,
                child: const Center(
                  child: Text(
                    "No Posts Yet",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

/// ✅ STATS WIDGET
Widget _statItem(String value, String label) {
  return Column(
    children: [
      Text(
        value,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
    ],
  );
}

/// ✅ SELECTED TAB WITH TEXT
Widget _tabItem(String title, bool isActive) {
  return Text(
    title,
    style: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: isActive ? Colors.black : Colors.grey.shade500,
    ),
  );
}

/// ✅ TAB WITH ICON
Widget _tabItemIcon(IconData icon) {
  return Icon(icon, size: 22, color: Colors.grey.shade500);
}
