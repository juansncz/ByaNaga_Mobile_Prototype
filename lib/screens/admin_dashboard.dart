import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Analytics, Feedback, Ratings
      child: Scaffold(
        backgroundColor: const Color(0xFFF2EFEA),
        appBar: AppBar(
          backgroundColor: const Color(0xFF6B5E3D),
          title: const Text(
            "ByNaga — Admin Dashboard",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear(); // Wipe session
                if (context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                }
              },
            ),
          ],
          bottom: const TabBar(
            labelColor: Colors.white,
            indicatorColor: Color(0xFFC5D6B8),
            tabs: [
              Tab(text: "Analytics"),
              Tab(text: "Feedback"),
              Tab(text: "Ratings"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildAnalyticsSection(),
            _buildFeedbackSection(),
            _buildRatingsSection(),
          ],
        ),
      ),
    );
  }

  // --- 1. Analytics Section (Line Chart) ---
  Widget _buildAnalyticsSection() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Visitor & Engagement Statistics",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3B4A2F),
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: true),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: Colors.grey.shade300),
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const months = ["Jan", "Feb", "Mar", "Apr", "May"];
                        if (value.toInt() < months.length) {
                          return Text(months[value.toInt()]);
                        }
                        return const Text("");
                      },
                    ),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 300),
                      FlSpot(1, 450),
                      FlSpot(2, 700),
                      FlSpot(3, 620),
                      FlSpot(4, 900),
                    ],
                    isCurved: true,
                    color: const Color(0xFF6B5E3D),
                    barWidth: 4,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: const Color(0xFF6B5E3D).withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 2. Feedback Section ---
  Widget _buildFeedbackSection() {
    final List<String> feedbacks = [
      "⭐ 4.5 — Loved the hotel recommendations!",
      "⭐ 3.8 — Needs more restaurant options.",
      "⭐ 5.0 — Very clean interface, easy to use!",
      "⭐ 4.2 — Weather info was really helpful.",
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: feedbacks.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) => ListTile(
        leading: const Icon(Icons.star, color: Colors.amber),
        title: Text(feedbacks[index]),
      ),
    );
  }

  // --- 3. Ratings Section (ProgressBar) ---
  Widget _buildRatingsSection() {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Overall User Ratings",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3B4A2F),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Average Rating: 4.25 / 5",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5B3A29),
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: const LinearProgressIndicator(
              value: 0.85, // 4.25 / 5 = 0.85
              minHeight: 15,
              backgroundColor: Colors.white,
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6B5E3D)),
            ),
          ),
        ],
      ),
    );
  }
}
