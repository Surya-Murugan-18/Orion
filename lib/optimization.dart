import 'package:flutter/material.dart';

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
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.eco, color: Colors.green),
            SizedBox(width: 8),
            Text(
              'ORION',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
            ),
          ],
        ),
         actions: [
          Container(
            
            child: IconButton(
              icon: Icon(Icons.account_circle, color: Colors.black),
              onPressed: () {},
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.black,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard',),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Reports', ),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Analytics'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
        currentIndex: 0,
        selectedLabelStyle: TextStyle(color: Colors.green),
        unselectedLabelStyle: TextStyle(color: Colors.black),
        showUnselectedLabels: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FuelOptimizationProgress(),
            SizedBox(height: 16),
            FleetComplianceStatus(),
            SizedBox(height: 16),
            RecentInspections(),
            SizedBox(height: 16),
            StockLevels(),
          ],
        ),
      ),
      backgroundColor: Colors.white,
    );
  }
}

class FuelOptimizationProgress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Fuel Optimization Progress',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 23, 61, 104),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              SizedBox(height:10),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 130,
                    height: 130,
                    child: CircularProgressIndicator(
                      value: 0.68,
                      strokeWidth: 8,
                      backgroundColor: Colors.grey.shade400,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                  ),
                  Text(
                    '68%',
                    style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'Target: 75% Reduction',
                style: TextStyle(color: Colors.grey.shade300, fontSize: 14),
              ),
              SizedBox(height: 20),
              LinearProgressIndicator(
                value: 0.68,
                backgroundColor: Colors.grey.shade400,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                minHeight: 8,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class FleetComplianceStatus extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 30)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Fleet Compliance Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatusCard('Vehicles Inspected', '85/100', Icons.directions_car),
              SizedBox(width: 16),
              _buildStatusCard('Pass Rate', '92%', Icons.check_circle),
            ],
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatusCard('Failed Vehicles', '8', Icons.warning),
              SizedBox(width: 16),
              _buildStatusCard('Next Inspection', '3 Days', Icons.event),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Icon(icon, color: Colors.blue),
              SizedBox(height: 8),
              Text(title, style: TextStyle(fontSize: 14)),
              SizedBox(height: 4),
              Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

// Similarly implement RecentInspections and StockLevels classes.


// Similarly implement RecentInspections and StockLevels classes.
class RecentInspections extends StatelessWidget {
  final List<Map<String, dynamic>> inspections = [
    {'id': 'VH-1234', 'date1': 'Jan 15', 'date2': 'Feb 15', 'status': Icons.check_circle, 'statusColor': Colors.green},
    {'id': 'VH-1235', 'date1': 'Jan 14', 'date2': 'Jan 28', 'status': Icons.cancel, 'statusColor': Colors.red},
    {'id': 'VH-1236', 'date1': 'Jan 14', 'date2': 'Feb 14', 'status': Icons.check_circle, 'statusColor': Colors.green},
    {'id': 'VH-1237', 'date1': 'Jan 13', 'date2': 'Feb 13', 'status': Icons.check_circle, 'statusColor': Colors.green},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('  Recent Inspections', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6, spreadRadius: 2)],
          ),
          child: Column(
            children: inspections.map((inspection) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.directions_car, color: Colors.blue),
                    SizedBox(width: 8),
                    Text(inspection['id'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(width: 8),
                    Icon(inspection['status'], color: inspection['statusColor']),
                    SizedBox(width: 8),
                    Text(inspection['date1'], style: TextStyle(fontSize: 14, color: Colors.black54)),
                    SizedBox(width: 8),
                    Text(inspection['date2'], style: TextStyle(fontSize: 14, color: Colors.black54)),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class StockLevels extends StatelessWidget {
  final List<Map<String, dynamic>> stockItems = [
    {'name': 'Fuel Filters', 'icon': Icons.filter_list, 'current': 245, 'status': 'Healthy', 'statusColor': Colors.green, 'reorder': 100},
    {'name': 'Oil Filters', 'icon': Icons.filter_alt, 'current': 82, 'status': 'Warning', 'statusColor': Colors.orange, 'reorder': 100},
    {'name': 'Brake Pads', 'icon': Icons.car_repair, 'current': 15, 'status': 'Critical', 'statusColor': Colors.red, 'reorder': 50},
    {'name': 'Windshield', 'icon': Icons.window, 'current': 156, 'status': 'Healthy', 'statusColor': Colors.green, 'reorder': 75},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Stock Levels', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6, spreadRadius: 2)],
          ),
          child: Table(
            columnWidths: {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1.2),
              3: FlexColumnWidth(1),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: Colors.blue.shade900, borderRadius: BorderRadius.circular(8)),
                children: [
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('  Item', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Current', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('   Status', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Reorder', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              ...stockItems.map((item) {
                return TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Row(
                        children: [
                          Icon(item['icon'], color: Colors.black),
                          SizedBox(width: 8),
                          Text(item['name'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(item['current'].toString(), style: TextStyle(fontSize: 16, color: Colors.black)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: item['statusColor'].withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          item['status'],
                          style: TextStyle(color: item['statusColor'], fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(item['reorder'].toString(), style: TextStyle(fontSize: 16, color: Colors.grey)),
                    ),
                  ],
                );
              }).toList(),
            ],
          ),
        ),
      ],
    );
  }
}
