import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ReportScreen(),
    );
  }
}

class ReportScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                color: Colors.grey[300],
                child: Center(
                  child: Text(
                    'Placeholder for Map',
                    style: TextStyle(color: Colors.black54, fontSize: 16),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 40,
              left: 20,
              right: 20,
              child: SearchBar(),
            ),
            Positioned(
              bottom: 20,
              right: 20,
              child: FloatingActionButton(
                onPressed: () {},
                backgroundColor: Colors.white,
                child: Icon(Icons.my_location, color: Colors.blue),
              ),
            ),
            Column(
              children: [
                SizedBox(height: 350),
                ReportList(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search location...',
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search, color: Colors.grey),
              ),
            ),
          ),
          Icon(Icons.filter_list, color: Colors.grey),
        ],
      ),
    );
  }
}

class ReportList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CategoryIcons(),
          SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 0, bottom: 10),
              child: Text('   Recent Reports', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
          ReportItem(icon: Icons.traffic, title: 'Traffic', location: 'Main St & 5th Ave', severity: 'Heavy', color: Colors.orange, time: '2 min ago'),
          ReportItem(icon: Icons.construction, title: 'Construction', location: 'West Highway Bridge', severity: 'Major', color: Colors.red, time: '15 min ago'),
          ReportItem(icon: Icons.local_car_wash, title: 'Pothole', location: 'Park Road', severity: 'Minor', color: Colors.yellow, time: '25 min ago'),
          ReportItem(icon: Icons.ev_station, title: 'EV Station', location: 'Central Parking Garage', severity: '4/6 Available', color: Colors.blue, time: '1 hour ago'),
        ],
      ),
    );
  }
}

class CategoryIcons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CircularCategoryItem(icon: Icons.traffic, label: 'Traffic', color: Colors.orange),
        CircularCategoryItem(icon: Icons.local_car_wash, label: 'Pothole', color: Colors.yellow),
        CircularCategoryItem(icon: Icons.construction, label: 'Construction', color: Colors.red),
        CircularCategoryItem(icon: Icons.ev_station, label: 'EV Charging', color: Colors.blue),
      ],
    );
  }
}

class CircularCategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  CircularCategoryItem({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.2),
          ),
          child: Icon(icon, color: color, size: 30),
        ),
        SizedBox(height: 5),
        Text(label, style: TextStyle(color: Colors.black54)),
      ],
    );
  }
}

class ReportItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String location;
  final String severity;
  final Color color;
  final String time;

  ReportItem({required this.icon, required this.title, required this.location, required this.severity, required this.color, required this.time});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.2),
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(location, style: TextStyle(color: Colors.grey)),
                Row(
                  children: [
                    Icon(Icons.person, size: 16, color: Colors.grey),
                    SizedBox(width: 5),
                    Text('Verified User', style: TextStyle(color: Colors.grey)),
                    SizedBox(width: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                      child: Text(severity, style: TextStyle(color: color)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(time, style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}