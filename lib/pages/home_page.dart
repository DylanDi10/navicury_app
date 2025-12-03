import 'package:flutter/material.dart';
import 'package:navicury_tarea/pages/dashboard_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF1E3C72),
        title:  Text("Navicury", style: TextStyle(color: Colors.white)),
        
      ),
      body: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DashboardScreen()),
          );
        },
        child:Container(
          
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Pulse para iniciar", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              Icon(Icons.touch_app, size: 300),
            ],
          ),
          
          ),
          
        ),
      );
      

  }
}
