import 'package:flutter/material.dart';

Widget _buildTipPage(String title, List tips) {
  return Scaffold(
    appBar: AppBar(
      title: Text(title),
      backgroundColor: Colors.teal,
      foregroundColor: Colors.white,
    ),
    backgroundColor: Colors.teal.shade50,
    body: ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: tips.length,
      itemBuilder: (context, index) {
        final tip = tips[index];
        return Card(
          elevation: 4,
          margin: EdgeInsets.only(bottom: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(tip.imageAsset, height: 180, width: double.infinity, fit: BoxFit.cover),
                ),
                SizedBox(height: 12),
                Text(
                  tip.title,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal.shade700),
                ),
                SizedBox(height: 8),
                Text(
                  tip.description,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
                SizedBox(height: 12),
                Text("Remedies:", style: TextStyle(fontWeight: FontWeight.w600)),
                ...tip.remedies.map((remedy) => Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle_outline, color: Colors.teal, size: 20),
                          SizedBox(width: 8),
                          Expanded(child: Text(remedy)),
                        ],
                      )),
                    ),
              ],
            ),
          ),
        );
      },
    ),
    bottomNavigationBar: Padding(
      padding: const EdgeInsets.all(12.0),
      child: Text(
        "Always do a patch test before trying new remedies.",
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.teal.shade800, fontStyle: FontStyle.italic),
      ),
    ),
  );
}
