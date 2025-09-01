import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:fl_chart/fl_chart.dart';

class TimeSheetController extends GetxController {
  var selectedMonth = "August, 2025".obs;
  var totalHours = "221 hr 30 min".obs;
  var monthlyHours = "36 hr 32 min".obs;
  var irregularities = {
    "Punch Out Missing": 18,
    "Pending Attendance": 3,
    "Rejected Attendance": 0,
    "Early Out": 0,
    "Late In": 0,
    "Absent Days": 1,
  }.obs;
}

class TimeSheetScreen extends StatelessWidget {
  const TimeSheetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(TimeSheetController());
    final isWide = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Time Sheet"),
        actions: [
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text("Weekly"),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Obx(
        () => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Calendar with table_calendar
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: TableCalendar(
                      focusedDay: DateTime.now(),
                      firstDay: DateTime.utc(2020, 1, 1),
                      lastDay: DateTime.utc(2030, 12, 31),
                      calendarFormat: CalendarFormat.month,
                      headerStyle: const HeaderStyle(
                        formatButtonVisible: false,
                        titleCentered: true,
                      ),
                      availableGestures: AvailableGestures.all,
                      onDaySelected: (day, focusedDay) {
                        print("Selected day: $day");
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Total & Monthly Hours
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              c.totalHours.value,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text("Total Time"),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              c.monthlyHours.value,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text("Monthly Hours Spent"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Pie Chart of irregularities
                Card(
                  child: SizedBox(
                    height: 250,
                    child: PieChart(
                      PieChartData(
                        sections: c.irregularities.entries.map((e) {
                          return PieChartSectionData(
                            title: "${e.value}",
                            value: e.value.toDouble(),
                            color: _getColorForType(e.key),
                            radius: 60,
                            titleStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          );
                        }).toList(),
                        sectionsSpace: 2,
                        centerSpaceRadius: 30,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Irregularities List as colored cards
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: c.irregularities.entries.map((e) {
                    return Container(
                      width: isWide
                          ? 200
                          : MediaQuery.of(context).size.width / 2 - 24,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _getColorForType(e.key),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "${e.value}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            e.key,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getColorForType(String key) {
    if (key.contains("Punch Out")) return Colors.orange;
    if (key.contains("Pending")) return Colors.yellow.shade700;
    if (key.contains("Rejected") || key.contains("Absent")) return Colors.red;
    return Colors.teal;
  }
}
