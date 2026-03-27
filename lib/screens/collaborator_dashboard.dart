import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CollaboratorDashboard extends StatelessWidget {
  const CollaboratorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // 4 Tabs: Analytics, Feedback, Performance, Profile
      child: Scaffold(
        backgroundColor: const Color(0xFFF2EFEA),
        appBar: AppBar(
          backgroundColor: const Color(0xFF6B5E3D),
          title: const Text(
            "ByaNaga — Partner Dashboard",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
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
              child: const Text(
                "Logout",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Color(0xFFC5D6B8),
            tabs: [
              Tab(text: "Analytics", icon: Icon(Icons.bar_chart)),
              Tab(text: "Feedback", icon: Icon(Icons.comment)),
              Tab(text: "Performance", icon: Icon(Icons.trending_up)),
              Tab(text: "Profile", icon: Icon(Icons.business)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildAnalyticsSection(),
            _buildFeedbackSection(),
            _buildPerformanceSection(),
            _buildProfileSection(context),
          ],
        ),
      ),
    );
  }

  // --- 1. Analytics Section (BarChart) ---
  Widget _buildAnalyticsSection() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Visitor Analytics (This Month)",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3B4A2F),
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: BarChart(
              BarChartData(
                maxY: 800,
                barGroups: [
                  _makeGroupData(0, 420, "Wk 1"),
                  _makeGroupData(1, 560, "Wk 2"),
                  _makeGroupData(2, 730, "Wk 3"),
                  _makeGroupData(3, 610, "Wk 4"),
                ],
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: true, reservedSize: 40),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const titles = ["Week 1", "Week 2", "Week 3", "Week 4"];
                        return Text(titles[value.toInt()]);
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y, String label) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: const Color(0xFF6B5E3D),
          width: 30,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  // --- 2. Feedback Section (ListView) ---
  Widget _buildFeedbackSection() {
    final feedbacks = [
      {
        "rating": "5",
        "text": "Excellent service! Clean and well-maintained rooms.",
      },
      {"rating": "4", "text": "Good food but the waiting time was a bit long."},
      {
        "rating": "3",
        "text": "Average experience, staff could be more responsive.",
      },
      {"rating": "5", "text": "Great ambience and customer support!"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: feedbacks.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFC5D6B8),
              child: Text(feedbacks[index]["rating"]!),
            ),
            title: Text(feedbacks[index]["text"]!),
            trailing: const Icon(Icons.star, color: Colors.amber),
          ),
        );
      },
    );
  }

  // --- 3. Performance Section (Grid) ---
  Widget _buildPerformanceSection() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 3,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        children: [
          _performanceCard("👁️ Total Views", "2,320"),
          _performanceCard("📦 Bookings", "154"),
          _performanceCard("📈 Conversion", "6.6%"),
          _performanceCard("💰 Earnings", "₱48,200", isBold: true),
        ],
      ),
    );
  }

  Widget _performanceCard(String title, String value, {bool isBold = false}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // --- 4. Profile Section ---
  Widget _buildProfileSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Business Profile",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.hotel),
            title: Text("Riverside Suites"),
            subtitle: Text("Establishment"),
          ),
          const ListTile(
            leading: Icon(Icons.person),
            title: Text("Maria Dela Cruz"),
            subtitle: Text("Owner"),
          ),
          const ListTile(
            leading: Icon(Icons.phone),
            title: Text("+63 917 123 4567"),
            subtitle: Text("Contact"),
          ),
          const Spacer(),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6B5E3D),
              minimumSize: const Size(double.infinity, 50),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Profile editing coming soon!")),
              );
            },
            child: const Text(
              "Edit Business Information",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
