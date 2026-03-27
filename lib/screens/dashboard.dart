import 'package:flutter/material.dart';
import '../models/place.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ByNagaDashboard extends StatefulWidget {
  const ByNagaDashboard({super.key});

  @override
  State<ByNagaDashboard> createState() => _ByNagaDashboardState();
}

class _ByNagaDashboardState extends State<ByNagaDashboard> {
  final List<Place> hotels = [
    Place(
      id: "h1",
      type: "hotel",
      name: "Hotel Naga Central",
      desc: "Comfortable stay near downtown. Free Wi-Fi.",
      distance: "1.8 km",
      imgUrl: "assets/images/h1.jpg",
    ),
    Place(
      id: "h2",
      type: "hotel",
      name: "Riverside Suites",
      desc: "Scenic river view and local cuisine.",
      distance: "3.2 km",
      imgUrl: "assets/images/h2.jpg",
    ),
    Place(
      id: "h3",
      type: "hotel",
      name: "Greenfield Lodge",
      desc: "Eco-friendly lodge with garden.",
      distance: "2.0 km",
      imgUrl: "assets/images/h3.jpg",
    ),
    Place(
      id: "h4",
      type: "hotel",
      name: "Sunset Inn",
      desc: "Cozy rooms with sunset views.",
      distance: "2.7 km",
      imgUrl: "assets/images/h4.jpg",
    ),
    Place(
      id: "h5",
      type: "hotel",
      name: "Bayview Hotel",
      desc: "Modern amenities with bay view.",
      distance: "1.5 km",
      imgUrl: "assets/images/h5.jpg",
    ),
    Place(
      id: "h6",
      type: "hotel",
      name: "City Garden Hotel",
      desc: "Central location, lush garden surroundings.",
      distance: "3.0 km",
      imgUrl: "assets/images/h6.jpg",
    ),
  ];

  final List<Place> restos = [
    Place(
      id: "r1",
      type: "resto",
      name: "Resto Uno",
      desc: "Local seafood favorites.",
      distance: "900 m",
      imgUrl: "assets/images/r1.jpg",
    ),
    Place(
      id: "r2",
      type: "resto",
      name: "Cafe Barrio",
      desc: "Coffee & native pastries.",
      distance: "1.1 km",
      imgUrl: "assets/images/r2.jpg",
    ),
    Place(
      id: "r3",
      type: "resto",
      name: "Bayan Bistro",
      desc: "Filipino fusion dishes.",
      distance: "2.5 km",
      imgUrl: "assets/images/r3.jpg",
    ),
    Place(
      id: "r4",
      type: "resto",
      name: "Seaside Grill",
      desc: "Fresh seafood and cocktails.",
      distance: "2.2 km",
      imgUrl: "assets/images/r4.jpg",
    ),
    Place(
      id: "r5",
      type: "resto",
      name: "Heritage Café",
      desc: "Traditional Filipino breakfast dishes.",
      distance: "1.8 km",
      imgUrl: "assets/images/r5.jpg",
    ),
    Place(
      id: "r6",
      type: "resto",
      name: "The Green Table",
      desc: "Healthy organic options and salads.",
      distance: "2.9 km",
      imgUrl: "assets/images/r6.jpg",
    ),
  ];

  Place? _selectedPlace;
  String _currentTab = "FORECAST";
  String _forecastValue = "Stable";

  void _openDetails(Place p) {
    setState(() => _selectedPlace = p);
  }

  @override
  Widget build(BuildContext context) {
    // Determine screen width for responsive details panel
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF2EFEA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6B5E3D),
        title: const Text(
          "ByaNaga",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton.icon(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              }
            },
            icon: const Icon(Icons.logout, color: Colors.white, size: 18),
            label: const Text("Logout", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // FIX: Added horizontal scroll to prevent chip overflow
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ["FORECAST", "TRAFFIC", "RECOMMENDATIONS"].map((
                      tab,
                    ) {
                      bool isSelected = _currentTab == tab;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(tab),
                          selected: isSelected,
                          onSelected: (val) => setState(() {
                            _currentTab = tab;
                            _forecastValue = tab == "TRAFFIC"
                                ? "Low traffic"
                                : "Stable";
                          }),
                          selectedColor: const Color(0xFFC5D6B8),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 10),

                // Responsive Hero Box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDE6D1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Wrap(
                    // Changed to Wrap to prevent overflow on very small screens
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _currentTab,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF3B4A2F),
                            ),
                          ),
                          const Text("Live insights & spots"),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _forecastValue,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6B5E3D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Expanded(
                  child: ListView(
                    children: [
                      const Text(
                        "HOTELS",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildGrid(hotels, screenWidth),
                      const SizedBox(height: 30),
                      const Text(
                        "RESTOS",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildGrid(restos, screenWidth),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // SLIDING SIDE DETAILS PANEL (Now Responsive)
          if (_selectedPlace != null)
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                // Use 90% of screen width on mobile, or 380px on desktop
                width: screenWidth > 500 ? 380 : screenWidth * 0.9,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 15,
                      offset: const Offset(-5, 0),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Details",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () =>
                              setState(() => _selectedPlace = null),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        _selectedPlace!.imgUrl,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _selectedPlace!.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3B4A2F),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _selectedPlace!.desc,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6B5E3D),
                        minimumSize: const Size(double.infinity, 55),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Get Directions",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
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

  Widget _buildGrid(List<Place> list, double screenWidth) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        // Switch to 2 columns on small screens, 3 on larger ones
        crossAxisCount: screenWidth < 600 ? 2 : 3,
        childAspectRatio: 0.85,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final p = list[index];
        return GestureDetector(
          onTap: () => _openDetails(p),
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Image.asset(
                    p.imgUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        p.distance,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
