import 'package:flutter/material.dart';
import 'package:herb_heal/skin_type_detector.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> categories = const [
    {'title': 'Skincare', 'image': 'assets/images/skincare.jpeg', 'route': '/skincare'},
    {'title': 'Haircare', 'image': 'assets/images/haircare.jpeg', 'route': '/haircare'},
    {'title': 'Bodycare', 'image': 'assets/images/bodycare.jpeg', 'route': '/bodycare'},
    {'title': 'Diet', 'image': 'assets/images/diet.jpeg', 'route': '/diet'},
    {'title': 'Water Tracker', 'image': 'assets/images/water.jpeg', 'route': '/water_tracker'},
    {'title': 'Talk to Expert', 'image': 'assets/images/expert.jpeg', 'route': '/talk_to_expert'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Herb Heal - Categories'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, category['route']!);
                    },
                    child: Card(
                      color: Colors.green[50],
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(
                                category['image']!,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            category['title']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SkinTypeDetector()),
                );
              },
              child: const Text('Detect Skin Type'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/chatbot');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
              ),
              child: const Text('Chat with Skincare Expert'),
            ),
          ],
        ),
      ),
    );
  }
}
