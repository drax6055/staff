import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staff/homeScreen.dart';

// ---------------- Controller ----------------
class DrawerScreenController extends GetxController {
  var tabIndex = 0.obs;

  void changeTab(int index) {
    tabIndex.value = index;
  }
}

// ---------------- DrawerScreen ----------------
class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DrawerScreenController());
    final isWide = MediaQuery.of(context).size.width >= 900;

    final pages = [
      const HomeScreen(),
      const LeaveTab(),
      const ReportsTab(),
      const UpcomingTab(),
      const ProfileTab(),
    ];

    return Obx(() {
      return Scaffold(
        body: Row(
          children: [
            // 🌐 Web Navigation
            if (isWide)
              NavigationRail(
                selectedIndex: c.tabIndex.value,
                onDestinationSelected: c.changeTab,
                labelType: NavigationRailLabelType.all,
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.home),
                    label: Text("Home"),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.calendar_today),
                    label: Text("Leave"),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.bar_chart),
                    label: Text("Reports"),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.event),
                    label: Text("Upcoming"),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.person),
                    label: Text("Profile"),
                  ),
                ],
              ),

            // Main Content
            Expanded(
              child: IndexedStack(index: c.tabIndex.value, children: pages),
            ),
          ],
        ),

        // 📱 Mobile Navigation
        bottomNavigationBar: !isWide
            ? BottomNavigationBar(
                currentIndex: c.tabIndex.value,
                onTap: c.changeTab,
                type: BottomNavigationBarType.fixed,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: "Home",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.calendar_today),
                    label: "Leave",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.bar_chart),
                    label: "Reports",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.event),
                    label: "Upcoming",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: "Profile",
                  ),
                ],
              )
            : null,
      );
    });
  }
}

// ---------------- Tabs ----------------
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text("🏠 Punch In/Out + Stats"));
}

class LeaveTab extends StatelessWidget {
  const LeaveTab({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text("📅 Leave Application"));
}

class ReportsTab extends StatelessWidget {
  const ReportsTab({super.key});
  @override
  Widget build(BuildContext context) => const Center(
    child: Text("📊 Reports (Appointments, Commission, Earnings)"),
  );
}

class UpcomingTab extends StatelessWidget {
  const UpcomingTab({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text("📌 Upcoming Appointments"));
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});
  @override
  Widget build(BuildContext context) =>
      const Center(child: Text("👤 Profile Page"));
}
