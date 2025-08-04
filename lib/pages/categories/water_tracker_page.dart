import 'package:flutter/material.dart';

class WaterTrackerPage extends StatefulWidget {
  @override
  _WaterTrackerPageState createState() => _WaterTrackerPageState();
}

class _WaterTrackerPageState extends State<WaterTrackerPage> {
  int glassesDrunk = 0;
  final int dailyGoal = 8;

  void incrementGlasses() {
    if (glassesDrunk < dailyGoal) {
      setState(() {
        glassesDrunk++;
      });
    }
  }

  void resetTracker() {
    setState(() {
      glassesDrunk = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = glassesDrunk / dailyGoal;

    return Scaffold(
      appBar: AppBar(
        title: Text("Water Tracker"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.blue.shade50,
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Daily Goal: $dailyGoal glasses",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue.shade700),
            ),
            SizedBox(height: 20),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 150,
                  width: 150,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 12,
                    color: Colors.blue,
                    backgroundColor: Colors.blue.shade200,
                  ),
                ),
                Text(
                  "$glassesDrunk / $dailyGoal",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blue.shade900),
                ),
              ],
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: incrementGlasses,
              icon: Icon(Icons.local_drink),
              label: Text("Add a Glass"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle: TextStyle(fontSize: 18),
              ),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: resetTracker,
              child: Text("Reset"),
              style: TextButton.styleFrom(
                foregroundColor: Colors.blue.shade700,
                textStyle: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          "Stay hydrated for glowing skin and better health!",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.blue.shade800, fontStyle: FontStyle.italic),
        ),
      ),
    );
  }
}
