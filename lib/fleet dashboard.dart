import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
      backgroundColor: Colors.white,
      
      bottomNavigationBar: BottomNavigationBar(
         type: BottomNavigationBarType.fixed,
         backgroundColor: Colors.white,
        currentIndex: 0,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: 'Reports'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Analytics'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.eco, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          'ORION',
                          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.notifications_none),
                        SizedBox(width: 16),
                        Icon(Icons.account_circle),
                      ],
                    )
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildCard('Total Carbon Offset', '2,453 tons', '12%', Colors.green),
                    SizedBox(width: 8),
                    _buildCard('Fleet Compliance', '89%', '5%', Colors.green),
                    SizedBox(width: 8),
                    _buildCard('Inventory Health', '94%', '3%', Colors.red),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 23, 61, 104),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Carbon Offset Progress',
                        style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      Center(
                        child: LinearProgressIndicator(
                          value: 2453 / 3500,
                          backgroundColor: Colors.grey[300],
                          color: Colors.green,
                          minHeight: 8,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Current: 2,453 tons', style: TextStyle(color: Colors.white, fontSize: 12)),
                          Text('Target: 3,500 tons', style: TextStyle(color: Colors.white, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                _buildSectionTitle('Fleet Compliance Status'),
                SizedBox(height: 10),
                _buildFleetStatus(),
                
                _buildSectionTitle(''),
              
                _buildInventoryTable(),
                 
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(String title, String value, String percentage, Color changeColor) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 23, 61, 104),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: Colors.white, fontSize: 18)),
            SizedBox(height: 15),
            Text(value, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.trending_up, size: 14, color: changeColor),
                SizedBox(width: 4),
                Text(percentage, style: TextStyle(color: changeColor, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildFleetStatus() {
    return Column(
      children: List.generate(3, (index) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _fleetCard('VH00${index + 1}', '2024-01-${15 - index}', index % 2 == 0),
            _fleetCard('VH00${index + 4}', '2024-01-${15 - index}', index % 2 != 0),
          ],
        );
      }),
    );
  }

  Widget _fleetCard(String id, String date, bool isOk) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(10),
        margin: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 23, 61, 104),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(id, style: TextStyle(color: Colors.white, fontSize: 14)),
                Text('Last Check: $date', style: TextStyle(color: Colors.white70, fontSize: 10)),
              ],
            ),
            Icon(
              isOk ? Icons.check_circle : Icons.cancel,
              color: isOk ? Colors.green : Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInventoryTable() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0), // Removed extra space before title
        child: Text(
          'Inventory Management',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ),
      Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 23, 61, 104), // Dark blue background
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            
            Expanded(flex: 3, child: Text('Item', style: _headerStyle)),
            Expanded(flex: 1, child: Center(child: Text('Stock', style: _headerStyle))),
            Expanded(flex: 2, child: Align(alignment: Alignment.centerRight, child: Text('Status', style: _headerStyle))),
          ],
        ),
      ),
      SizedBox(height: 10),
      _buildInventoryRow('Electric Batteries', '245', 'Healthy', Colors.green),
      _buildInventoryRow('Solar Panels', '122', 'Warning', Colors.orange),
      _buildInventoryRow('Wind Turbines', '32', 'Critical', Colors.red),
      _buildInventoryRow('EV Chargers', '89', 'Healthy', Colors.green),
      _buildInventoryRow('Smart Meters', '56', 'Warning', Colors.orange),
    ],
  );
}

Widget _buildInventoryRow(String item, String stock, String status, Color statusColor) {
  return Container(
    margin: EdgeInsets.symmetric(vertical: 6),
    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
    child: Row(
      children: [
        Expanded(flex: 3, child: Text(item, style: _rowTextStyle)),
        Expanded(flex: 1, child: Center(child: Text(stock, style: _rowTextStyle))),
        Expanded(
          flex: 2,
          child: Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                status,
                style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

final TextStyle _headerStyle = TextStyle(color: Colors.white, fontWeight: FontWeight.bold);
final TextStyle _rowTextStyle = TextStyle(color: Colors.black, fontWeight: FontWeight.bold);

}
