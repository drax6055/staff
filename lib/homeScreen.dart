import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staff/timestamp.dart';

class HomeController extends GetxController {
  var timer = "02:04:38".obs;
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(HomeController());
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 900;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row(
          children: [
            const CircleAvatar(radius: 20, child: Text("DS")),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Dhairya Soni",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  "Web Developer",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        actions: const [
          Icon(Icons.mic, color: Colors.black54),
          SizedBox(width: 12),
          Icon(Icons.notifications, color: Colors.black54),
          SizedBox(width: 16),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Column(
              children: [
                // 🔔 Missing Punch Out Banner
                _BannerCard(
                  message: "⚠ Punch out missing on 29th Aug 2025",
                  color: Colors.red.shade100,
                  textColor: Colors.red,
                ),
                const SizedBox(height: 16),

                // 🕑 Punch Section
                _PunchCard(controller: c),
                const SizedBox(height: 20),

                // 📢 Banner / Promo
                _PromoBanner(),
                const SizedBox(height: 20),

                // 🗂️ Quick Actions Row
                Row(
                  children: const [
                    Expanded(
                      child: _ActionTile(
                        title: "Leave",
                        icon: Icons.calendar_today,
                        color: Colors.indigo,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _ActionTile(
                        title: "My Expense",
                        icon: Icons.attach_money,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // 👥 Team Section
                _SectionHeader(title: "My Team", count: 7),
                const SizedBox(height: 10),
                SizedBox(
                  height: 90,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      _TeamMember(name: "Prem", initials: "PD", status: true),
                      _TeamMember(name: "Ajay", initials: "AM", status: false),
                      _TeamMember(
                        name: "Dhairya",
                        initials: "DS",
                        status: true,
                      ),
                      _TeamMember(name: "Aditi", initials: "AP", status: true),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 📌 Quick Access
                _SectionHeader(title: "Quick Access", count: 12),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: isWide ? 6 : 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  children: const [
                    _QuickTile(icon: Icons.article, label: "Circular"),
                    _QuickTile(icon: Icons.forum, label: "Discussion"),
                    _QuickTile(icon: Icons.shopping_cart, label: "Take Order"),
                    _QuickTile(icon: Icons.map, label: "My Visits"),
                    _QuickTile(icon: Icons.work, label: "Work Allocation"),
                    _QuickTile(icon: Icons.inventory, label: "Assets"),
                    _QuickTile(icon: Icons.task, label: "Tasks"),
                    _QuickTile(icon: Icons.receipt, label: "Payslip"),
                    _QuickTile(
                      icon: Icons.insert_drive_file,
                      label: "Documents",
                    ),
                    _QuickTile(
                      icon: Icons.account_balance,
                      label: "Tax Exemption",
                    ),
                    _QuickTile(icon: Icons.event, label: "Events"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- Widgets ----------------

class _BannerCard extends StatelessWidget {
  final String message;
  final Color color;
  final Color textColor;
  const _BannerCard({
    required this.message,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        message,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }
}

class _PunchCard extends StatelessWidget {
  final HomeController controller;
  const _PunchCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Punch In 09:28 AM 30-08-2025",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                // Timer Circle
                Expanded(
                  child: Obx(
                    () =>
                        // SizedBox(
                        // height: 120,
                        // width: 120,
                        // child:
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              height: 150,
                              width: 210,
                              child: CircularProgressIndicator(
                                value: 0.6,
                                strokeWidth: 8,
                                backgroundColor: Colors.grey.shade300,
                                color: Colors.teal,
                              ),
                            ),
                            Text(
                              controller.timer.value,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                    // ),
                  ),
                ),

                const SizedBox(width: 20),

                // Buttons
                Expanded(
                  child: Column(
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.logout),
                        label: const Text("Punch Out"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          minimumSize: const Size.fromHeight(45),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {},
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.coffee),
                        label: const Text("Break"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          minimumSize: const Size.fromHeight(45),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {},
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.schedule),
                        label: const Text("My Timecard"),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(45),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Get.to(TimeSheetScreen());
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Colors.indigo, Colors.blueAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          "🚀 Your Daily Companion at Work",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  const _ActionTile({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 36, color: color),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final int count;
  const _SectionHeader({required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 6),
        Chip(
          label: Text("$count"),
          backgroundColor: Colors.indigo.shade50,
          labelStyle: const TextStyle(color: Colors.indigo),
        ),
      ],
    );
  }
}

class _TeamMember extends StatelessWidget {
  final String name;
  final String initials;
  final bool status;
  const _TeamMember({
    required this.name,
    required this.initials,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 14),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(radius: 28, child: Text(initials)),
              Positioned(
                right: 0,
                bottom: 0,
                child: CircleAvatar(
                  radius: 7,
                  backgroundColor: status ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(name, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  final IconData icon;
  final String label;
  const _QuickTile({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 32, color: Colors.indigo),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
