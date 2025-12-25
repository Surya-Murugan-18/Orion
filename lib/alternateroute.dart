import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavigationScreen(),
    );
  }
}

class NavigationScreen extends StatelessWidget {
  NavigationScreen({super.key});

  final List<Map<String, dynamic>> routes = [
    {
      'title': 'Route 1',
      'via': 'via Highway 1',
      'time': '32 min',
      'distance': '28.5 km',
      'traffic': 'Low Traffic',
      'trafficColor': Colors.green,
      'percentage': '85%'
    },
    {
      'title': 'Route 2',
      'via': 'via Highway 2',
      'time': '38 min',
      'distance': '26.2 km',
      'traffic': 'Medium Traffic',
      'trafficColor': Colors.orange,
      'percentage': '92%'
    },
    {
      'title': 'Route 3',
      'via': 'via Highway 3',
      'time': '45 min',
      'distance': '30.1 km',
      'traffic': 'High Traffic',
      'trafficColor': Colors.red,
      'percentage': '78%'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          _buildCircularIcon(Icons.add),
          SizedBox(width: 10),
          _buildCircularIcon(Icons.remove),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          child: Column(
            children: [
              // Placeholder with tabs inside at the top
              Container(
                height: 350, // Increased height for tabs + placeholder
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Tabs inside placeholder (at the top)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildTab('Fastest', Icons.directions, Colors.blue),
                        _buildTab('Eco', Icons.local_gas_station, Colors.green),
                        _buildTab('Safe', Icons.shield, Colors.yellow),
                      ],
                    ),
                    SizedBox(height: 10),
                    // Placeholder Box (Map section)
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Placeholder for Map',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Alternative Routes',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ...routes.map((route) => _buildRouteCard(route)).toList(),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.green),
                            SizedBox(width: 5),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Current Location'),
                                Text('123 Destination St.', style: TextStyle(color: Colors.black)),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('Total Distance', style: TextStyle(color: Colors.grey)),
                            Text('28.5 km', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 20),
                      ),
                      onPressed: () {},
                      child: Center(
                        child: Text(
                          'Start Navigation',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // All tabs are equal in size
  Widget _buildTab(String text, IconData icon, Color color) {
    return Container(
      width: 100, // Fixed width for uniformity
      height: 80, // Fixed height for all tabs
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 30),
          SizedBox(height: 5),
          Text(text, style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildRouteCard(Map<String, dynamic> route) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(route['title'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(route['traffic'], style: TextStyle(color: route['trafficColor'])),
              ],
            ),
            Text(route['via'], style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(children: [Icon(Icons.access_time, color: Colors.grey), Text(route['time'])]),
                Column(children: [Icon(Icons.directions_car, color: Colors.grey), Text(route['distance'])]),
                Column(children: [Icon(Icons.speed, color: Colors.grey), Text(route['percentage'])]),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircularIcon(IconData icon) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey[300],
      ),
      padding: EdgeInsets.all(8),
      child: Icon(icon, color: Colors.black),
    );
  }
}
