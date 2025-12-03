import 'package:flutter/material.dart';

class EquipmentDetailScreen extends StatefulWidget {
  final String equipmentName;
  const EquipmentDetailScreen({super.key, required this.equipmentName});

  @override
  State<EquipmentDetailScreen> createState() => _EquipmentDetailScreenState();
}

class _EquipmentDetailScreenState extends State<EquipmentDetailScreen> {
  bool isSwitchedOn = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Navicury", style: TextStyle(color: Colors.white)),
        backgroundColor:  Color(0xFF1E3C72),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    _buildDetailRow("Fabricante:", widget.equipmentName),
                    _buildDetailRow("Modelo:", "TP-KINT"),
                    _buildDetailRow("MAC:", "30:40:FC:30:PT:40"),

                    SizedBox(height: 30),
                    Divider(),
                    SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            isSwitchedOn = !isSwitchedOn;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: isSwitchedOn ? Colors.red : Colors.blue,
                          ),
                          backgroundColor: isSwitchedOn
                              ? Colors.red.withOpacity(0.1)
                              : Colors.transparent,
                        ),
                        child: Text(
                          isSwitchedOn ? "Apagar" : "Encender",
                          style: TextStyle(
                            fontSize: 18,
                            color: isSwitchedOn ? Colors.red : Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 16, color: Colors.grey)),
          Text(
            value,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
