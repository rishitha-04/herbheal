import 'package:flutter/material.dart';

class TalkToExpertPage extends StatelessWidget {
  final List<Map<String, String>> experts = [
    {
      "name": "Dr. Priya Sharma",
      "specialty": "Dermatologist",
      "contact": "priya.sharma@example.com",
      "imageAsset": "assets/images/dermat.jpeg",
    },
    {
      "name": "Mr. Rahul Singh",
      "specialty": "Nutritionist",
      "contact": "rahul.singh@example.com",
      "imageAsset": "assets/images/nutritionist.jpeg",
    },
    {
      "name": "Ms. Rishitha",
      "specialty": "Nutritionist",
      "contact": "rahul.singh@example.com",
      "imageAsset": "assets/images/nutritionist.jpeg",
    },
    {
      "name": "Mr. Rahul Singh",
      "specialty": "Nutritionist",
      "contact": "rahul.singh@example.com",
      "imageAsset": "assets/images/nutritionist.jpeg",
    },
    {
      "name": "Ms. Anjali Verma",
      "specialty": "Haircare Specialist",
      "contact": "anjali.verma@example.com",
      "imageAsset": "assets/images/haircarespecialist.jpeg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Talk to an Expert"),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.pink.shade50,
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: experts.length,
        separatorBuilder: (_, __) => Divider(),
        itemBuilder: (context, index) {
          final expert = experts[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Image.asset(
                  expert["imageAsset"]!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                expert["name"]!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("${expert["specialty"]}\n${expert["contact"]}"),
              isThreeLine: true,
              trailing: Icon(Icons.chat, color: Colors.pink),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Contact ${expert["name"]} via email")),
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          "Connect with experts for personalized advice.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.pink.shade800, fontStyle: FontStyle.italic),
        ),
      ),
    );
  }
}
