import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:badges/badges.dart' as badges; // استيراد الحزمة مع اسم بديل
import 'package:vertevia/intrface/SupportPage.dart';
import 'package:vertevia/intrface/historique.dart';
import 'dart:async';
import 'package:vertevia/intrface/notif.dart';
import 'package:vertevia/intrface/login.dart';

class SensorDashboard extends StatefulWidget {
  @override
  _SensorDashboardState createState() => _SensorDashboardState();
}

class _SensorDashboardState extends State<SensorDashboard> {
  double temperature = 0.0;
  double humidity = 0.0;
  double light = 0.0;
  double ph = 7.0;
  double waterLevel = 50.0;
  List<String> notifications = [];
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startUpdatingData();
  }

  void _startUpdatingData() {
    _timer = Timer.periodic(Duration(seconds: 2), (timer) {
      if (!mounted) return;
      setState(() {
        temperature = 20 + (5 * (timer.tick % 5));
        humidity = 50 + (2 * (timer.tick % 10));
        light = 200 + (10 * (timer.tick % 8));
        ph = 6.5 + (0.1 * (timer.tick % 6));
        waterLevel = 30 + (2 * (timer.tick % 10));
      });
      _checkForAlerts();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _checkForAlerts() {
    if (temperature > 30) {
      _addNotification(
        "High Temperature",
        "${temperature.toStringAsFixed(1)} °C",
      );
    }
    if (waterLevel < 40) {
      _addNotification("Low Water Level", "${waterLevel.toStringAsFixed(1)} %");
    }
  }

  void _addNotification(String title, String message) {
    if (!mounted) return;
    setState(() {
      notifications.insert(0, "[${DateTime.now().toLocal()}] $title: $message");
    });
  }

  void _logout() {
    _timer?.cancel();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF184A45),
        title: Text(
          "Sensor Dashboard",
          style: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.3),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: badges.Badge(
              badgeContent: Text(
                notifications.length > 4
                    ? "+4"
                    : notifications.length.toString(),
                style: TextStyle(color: Colors.white),
              ),
              badgeColor: Colors.red,
              showBadge: notifications.isNotEmpty,
              child: IconButton(
                icon: Icon(Icons.notifications, size: 30, color: Colors.white),
                onPressed:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                                NotificationsPage(notifications: notifications),
                      ),
                    ),
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.history, size: 30, color: Colors.white),
            onPressed:
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HistoriquePage()),
                ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D986A), Color(0xFF184A45)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Text(
                "Menu",
                style: GoogleFonts.lora(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.support, size: 30, color: Color(0xFF184A45)),
              title: Text(
                "Support",
                style: GoogleFonts.lora(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.brown[800],
                ),
              ),
              onTap:
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SupportPage()),
                  ),
            ),
            ListTile(
              leading: Icon(
                Icons.exit_to_app,
                size: 30,
                color: Color(0xFF184A45),
              ),
              title: Text(
                "Logout",
                style: GoogleFonts.lora(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.brown[800],
                ),
              ),
              onTap: _logout,
            ),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/42.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              _buildSensorCard(
                "Temperature",
                "${temperature.toStringAsFixed(1)} °C",
                Icons.thermostat,
                Colors.orange[400]!,
              ),
              SizedBox(height: 16),
              _buildSensorCard(
                "Humidity",
                "${humidity.toStringAsFixed(1)} %",
                Icons.water_drop,
                Colors.blue[300]!,
              ),
              SizedBox(height: 16),
              _buildSensorCard(
                "Light",
                "${light.toStringAsFixed(1)} lx",
                Icons.wb_sunny,
                Colors.amber[600]!,
              ),
              SizedBox(height: 16),
              _buildSensorCard(
                "pH",
                "${ph.toStringAsFixed(2)}",
                Icons.science,
                Colors.teal[400]!,
              ),
              SizedBox(height: 16),
              _buildSensorCard(
                "Water Level",
                "${waterLevel.toStringAsFixed(1)} %",
                Icons.water,
                Colors.cyan[400]!,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSensorCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white.withOpacity(0.9),
      shadowColor: Colors.black.withOpacity(0.3),
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(icon, size: 50, color: color),
            SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.lora(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown[800],
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  value,
                  style: GoogleFonts.lora(
                    fontSize: 18,
                    color: Colors.brown[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
