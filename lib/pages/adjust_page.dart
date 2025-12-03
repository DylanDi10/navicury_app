import 'package:flutter/material.dart';

class AdjustScreen extends StatefulWidget {
  const AdjustScreen({super.key});

  @override
  State<AdjustScreen> createState() => _AdjustScreenState();
}

class _AdjustScreenState extends State<AdjustScreen> {
  double _lightValue = 51;
  double _tempValue = 24;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ajustar")),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Luz", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Text("0"),
                Expanded(
                  child: Slider(
                    value: _lightValue,
                    min: 0,
                    max: 100,
                    divisions: 100,
                    label: _lightValue.round().toString(),
                    onChanged: (double value) {
                      setState(() {
                        _lightValue = value;
                      });
                    },
                  ),
                ),
                Text("100"),
              ],
            ),
            Center(
              child: Text(
                "${_lightValue.round()}%",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 40),

            Text("Temperatura", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Text("16°"),
                Expanded(
                  child: Slider(
                    value: _tempValue,
                    min: 16,
                    max: 32,
                    divisions: 16,
                    label: _tempValue.round().toString(),
                    onChanged: (double value) {
                      setState(() {
                        _tempValue = value;
                      });
                    },
                  ),
                ),
                Text("32°"),
              ],
            ),
            Center(
              child: Text(
                "${_tempValue.round()}°C",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
