import 'package:flutter/material.dart';

class TravelyHomePage extends StatelessWidget {
  final List<Map<String, dynamic>> banners = [
    {"image": "assets/images/maldives.jpg"},
    {"image": "assets/images/switzerland.jpg"},
    {"image": "assets/images/turkey.jpg"},
  ];

  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.flight_takeoff, "title": "Flights"},
    {"icon": Icons.hotel, "title": "Hotels"},
    {"icon": Icons.directions_car, "title": "Tours"},
    {"icon": Icons.restaurant, "title": "Food"},
  ];

  final List<Map<String, dynamic>> popularDestinations = [
    {"name": "Paris", "image": "assets/images/paris.jpg", "rating": 9.5},
    {"name": "Bali", "image": "assets/images/bali.jpg", "rating": 9.3},
    {"name": "Japan", "image": "assets/images/japan.jpg", "rating": 9.7},
    {"name": "New York", "image": "assets/images/newyork.jpg", "rating": 9.0},
  ];

  final List<Map<String, dynamic>> recommended = [
    {"name": "Santorini", "image": "assets/images/santorini.jpg", "price": "\$220"},
    {"name": "Dubai", "image": "assets/images/dubai.jpg", "price": "\$180"},
    {"name": "Italy", "image": "assets/images/italy.jpg", "price": "\$250"},
    {"name": "Thailand", "image": "assets/images/thailand.jpg", "price": "\$150"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("TravelX", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search Bar
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search destination...",
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: Colors.white),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: TextStyle(color: Colors.white),
              ),
            ),

            // 📸 Banner Carousel
            SizedBox(
              height: 200,
              child: PageView.builder(
                itemCount: banners.length,
                controller: PageController(viewportFraction: 0.9),
                itemBuilder: (context, index) {
                  final banner = banners[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        "assets/maldives.jpg",
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 20),

            // 🏷 Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text("Categories", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 90,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.deepPurple,
                          child: Icon(cat["icon"], color: Colors.white, size: 28),
                        ),
                        SizedBox(height: 6),
                        Text(cat["title"], style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 20),

            // 🌍 Popular Destinations
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text("Popular Destinations", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: popularDestinations.length,
                itemBuilder: (context, index) {
                  final dest = popularDestinations[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          Image.asset("assets/maldives.jpg", width: 160, fit: BoxFit.cover),
                          Positioned(
                            bottom: 10,
                            left: 10,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(dest["name"], style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    SizedBox(width: 4),
                                    Text(dest["rating"].toString(), style: TextStyle(color: Colors.white)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 20),

            // 🏖 Recommended Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text("Recommended for You", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            GridView.builder(
              padding: EdgeInsets.all(12),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: recommended.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                final rec = recommended[index];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset("assets/tyrkey.jpg", fit: BoxFit.cover),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 10,
                        right: 10,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(rec["name"], style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                            SizedBox(height: 4),
                            Text(rec["price"], style: TextStyle(color: Colors.amber, fontSize: 14, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
