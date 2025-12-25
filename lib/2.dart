import 'dart:ui';
//import 'package:fl_chart/fl_chart.dart'; // 

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E1B2A), 
      appBar: AppBar(
        backgroundColor: Color(0xFF0E1B2A),
        elevation: 0,
        leading: IconButton(
    icon: Icon(Icons.menu, color: Colors.white), 
    onPressed: () {
      // Open Drawer
      Scaffold.of(context).openDrawer();
    },
  ),
        title: TextField(
          decoration: InputDecoration(
            hintText: "  Search...",
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            suffixIcon: Icon(Icons.search, color: Colors.black),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(), // Placeholder for navigation drawer
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            
            DashboardCard(
              title: "Fuel Consumption",
              child: Container(
                height: 150,
                color: Colors.white, // Placeholder for chart
                child: Center(child: Text("Graph Placeholder")),
              ),
            ),



            SizedBox(height: 16),
            DashboardCard(
              title: "Incident Alerts",
              child: Column(
                children: [
                  IncidentAlertItem("Vehicle BR549 exceeded speed limit", "2 mins ago", Colors.red,),
                  IncidentAlertItem("Maintenance due for 3 vehicles", "15 mins ago", Colors.orange),
                  IncidentAlertItem("Unauthorized access attempt", "1 hour ago", Colors.red),
                  IncidentAlertItem("Low fuel warning - Vehicle TK421", "2 hours ago", Colors.orange),
                ],
              ),
            ),
            SizedBox(height: 16),
            DashboardCard(
              title: "Fleet Compliance",
              child: Column(
                children: [
                  ComplianceItem("Vehicle Insurance", true),
                  ComplianceItem("Safety Inspections", true),
                  ComplianceItem("Driver Licenses", false),
                  ComplianceItem("Maintenance Schedule", true),
                ],
              ),
            ),
            SizedBox(height: 16),
            DashboardCard(
  title: "Driver Fatigue Status",
  child: Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300, width: 2), 
      borderRadius: BorderRadius.circular(15),
      color: Colors.white, 
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1), 
          blurRadius: 4,
          offset: Offset(2, 2),
        ),
      ],
    ),
    padding: EdgeInsets.all(12), 
    child: Center(
      child: CircularProgressIndicatorWidget(percentage: 75),
    ),
  ),
),

            SizedBox(height: 16),
            WeatherCard(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF0E1B2A),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.insert_chart), label: "Reports"),
          BottomNavigationBarItem(icon: Icon(Icons.track_changes), label: "Tracking"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// Reusable Card Widget
class DashboardCard extends StatelessWidget {
  final String title;
  final Widget child;

  DashboardCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

// Incident Alert Item Widget with Outline Border
Widget IncidentAlertItem(String text, String time, Color color) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300, width: 1), 
      borderRadius: BorderRadius.circular(10), 
      color: Colors.white, 
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05), 
          blurRadius: 2,
          offset: Offset(1, 1),
        ),
      ],
    ),
    margin: EdgeInsets.symmetric(vertical: 6), 
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    child: Row(
      children: [
        Icon(Icons.circle, color: color, size: 12), 
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.black)),
              SizedBox(height: 4),
              Text(time, style: TextStyle(fontSize: 14, color: Colors.grey)),
            ],
          ),
        ),
      ],
    ),
  );
}

// Compliance Item Widget with Outline Border
Widget ComplianceItem(String text, bool isCompliant) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300, width: 1), 
      borderRadius: BorderRadius.circular(10), 
      color: Colors.white, 
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05), 
          blurRadius: 2,
          offset: Offset(1, 1),
        ),
      ],
    ),
    margin: EdgeInsets.symmetric(vertical: 6), 
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10), 
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.black),
        ),
        Icon(
          isCompliant ? Icons.check_circle : Icons.cancel,
          color: isCompliant ? Colors.green : Colors.red, 
        ),
      ],
    ),
  );
}

// Circular Progress Indicator for Fatigue Status
class CircularProgressIndicatorWidget extends StatelessWidget {
  final int percentage;

  CircularProgressIndicatorWidget({required this.percentage});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      width: 100,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: percentage / 100,
            strokeWidth: 8,
            backgroundColor: Colors.red,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
          ),
          Center(
            child: Text("$percentage%", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

// Weather Card
class WeatherCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blueGrey[900],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("23°C", style: TextStyle(fontSize: 22,color: Colors.white, fontWeight: FontWeight.bold)),
                Text("Chennai, TN", style: TextStyle(fontSize: 16, color: Colors.grey)),
              ],
            ),
            Icon(Icons.wb_sunny, size: 40, color: Colors.yellow),
          ],
        ),
      ),
    );
  }
}
