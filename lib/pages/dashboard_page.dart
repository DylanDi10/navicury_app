import 'package:flutter/material.dart';
import 'package:navicury_tarea/pages/adjust_page.dart';
import 'package:navicury_tarea/pages/equipment_page.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Navicury", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF1E3C72),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Espacios",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildSpaceCard(context, "A"),
                  _buildSpaceCard(context, "B"),
                  _buildSpaceCard(context, "C"),
                ],
              ),
            ),
            SizedBox(height: 30),
            
            Text(
              "Equipos conectados",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, 
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  _buildEquipmentCard(context, "TV Cuarto", Icons.tv),
                  _buildEquipmentCard(context, "Refrigeradora", Icons.kitchen),
                  _buildEquipmentCard(context, "Puerta Sala", Icons.door_front_door),
                  _buildEquipmentCard(context, "Cochera", Icons.directions_car),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildSpaceCard(BuildContext context, String title) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AdjustScreen()),
        );
      },
      child: Container(
        width: 100,
        margin: EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.2))
          ],
          border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
                fontSize: 40, fontWeight: FontWeight.bold, color: Color(0xFF1E3C72)),
          ),
        ),
      ),
    );
  }

  Widget _buildEquipmentCard(BuildContext context, String name, IconData icon) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EquipmentDetailScreen(equipmentName: name),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.2))
          ],
          border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Color(0xFF1E3C72)),
            Text(name, style: TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
