import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ORION",style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
        backgroundColor: Color(0xFF0E1B2A), 
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu,color: Colors.white,),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications,color: Colors.white,),
            onPressed: () {},
          ),
        ],
      ),
      drawer: CustomDrawer(),
      body: Center(
        child: Text("Dashboard Content Here"),
      ),
    );
  }
}

class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Color(0xFF0E1B2A),

        child: Column(
          children: [
            // Profile Header
            UserAccountsDrawerHeader(
              accountName: Text("Manager", style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold)),
              accountEmail: Text("Enterprise Plan"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage("assets/profile.jpg"), // Add profile image
              ),
              decoration: BoxDecoration(
                color: Color(0xFF0E1B2A),

              ),
            ),
            // Drawer Items
            Expanded(
              child: ListView(
                children: [
                  _buildDrawerItem(Icons.dashboard, "Dashboard"),
                  _buildDrawerItem(Icons.directions_car, "Vehicle Management"),
                  _buildDrawerItem(Icons.map, "Route Optimization"),
                  _buildDrawerItem(Icons.security, "Fleet Security"),
                  _buildDrawerItem(Icons.people_alt, "Driver Management"),
                  _buildDrawerItem(Icons.emoji_emotions, "Customer Engagement"),
                  _buildDrawerItem(Icons.eco, "Sustainability"),
                  _buildDrawerItem(Icons.bar_chart, "Reports"),
                  SizedBox(height: 60),
               //   Divider(color: Colors.white24),
                  _buildDrawerItem(Icons.settings, "Settings"),
                  _buildDrawerItem(Icons.help_outline, "Help & Support"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: TextStyle(color: Colors.white, fontSize: 16)),
      onTap: () {
        // Handle Navigation Here
      },
    );
  }
}
