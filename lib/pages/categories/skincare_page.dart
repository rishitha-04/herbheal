import 'package:flutter/material.dart';

class TipItem {
  final String title;
  final String description;
  final List<String> remedies;  // We'll keep remedies empty or minimal here, as description has detailed steps.
  final String imageAsset;

  TipItem({
    required this.title,
    required this.description,
    required this.remedies,
    required this.imageAsset,
  });
}

class SkincarePage extends StatelessWidget {
  final List<TipItem> skincareTips = [
    TipItem(
      title: "Honey & Lemon Glow Mask\nCategory: Glowing Skin",
      description: '''
Ingredients:
1 tablespoon honey 🍯
1 teaspoon lemon juice 🍋

Steps:
1. Mix honey and lemon juice in a bowl.
2. Apply evenly on your clean face.
3. Leave it for 15 minutes.
4. Rinse with lukewarm water and pat dry.
5. Use 2–3 times a week for best results.

🧠 Tip: Do a patch test first; lemon can be irritating for sensitive skin.
''',
      remedies: [],
      imageAsset: 'assets/images/honey_lemon.jpg',
    ),
    TipItem(
      title: "Turmeric & Yogurt Brightening Pack\nCategory: Glowing / Even Skin Tone",
      description: '''
Ingredients:
1 teaspoon turmeric powder ✨
2 tablespoons plain yogurt 🥛

Steps:
1. Mix turmeric and yogurt into a smooth paste.
2. Apply a thin layer to your face and neck.
3. Leave it on for 15–20 minutes.
4. Wash off with lukewarm water.
5. Repeat 2 times a week.

⚠ Note: Avoid using too much turmeric to prevent yellow staining.
''',
      remedies: [],
      imageAsset: 'assets/images/turmeric_yogurt.jpg',
    ),
    TipItem(
      title: "Overnight Coconut Oil Therapy\nCategory: Dry Skin",
      description: '''
Ingredients:
1 teaspoon virgin coconut oil 🥥

Steps:
1. Cleanse your face before bedtime.
2. Gently massage coconut oil in circular motions.
3. Leave it on overnight.
4. Rinse off in the morning with a mild cleanser.

Suitable for daily use.
''',
      remedies: [],
      imageAsset: 'assets/images/coconut_oil.jpg',
    ),
    TipItem(
      title: "Tomato & Honey Pore Cleaner\nCategory: Acne / Oily Skin",
      description: '''
Ingredients:
1 tablespoon tomato pulp 🍅
1 teaspoon honey 🍯

Steps:
1. Blend or mash the tomato to extract pulp.
2. Mix with honey in a small bowl.
3. Apply on the face and let it sit for 15 minutes.
4. Rinse off with cool water.
5. Use 2–3 times a week.
''',
      remedies: [],
      imageAsset: 'assets/images/tomato_honey.jpg',
    ),
    TipItem(
      title: "Cucumber & Aloe Vera Cooling Mask\nCategory: Tan Removal / Soothing",
      description: '''
Ingredients:
1 tablespoon cucumber juice 🥒
1 tablespoon aloe vera gel 🌿

Steps:
1. Mix cucumber juice and aloe vera gel.
2. Apply to face and leave for 20 minutes.
3. Rinse with cool water.
4. Use every other day for soothing effects.
''',
      remedies: [],
      imageAsset: 'assets/images/cucumber_aloe.jpg',
    ),
    TipItem(
      title: "Orange Peel & Milk Exfoliator\nCategory: Brightening / De-Tan",
      description: '''
Ingredients:
1 tablespoon orange peel powder 🍊
Raw milk as needed 🥛

Steps:
1. Mix orange peel powder with milk to make a paste.
2. Gently scrub your face in circular motions.
3. Let it sit for 10 minutes.
4. Rinse off with lukewarm water.
5. Use 2–3 times a week.
''',
      remedies: [],
      imageAsset: 'assets/images/orange_peel.jpg',
    ),
    TipItem(
      title: "Green Tea & Rice Flour Scrub\nCategory: Anti-Aging / Exfoliation",
      description: '''
Ingredients:
1 tablespoon used green tea leaves 🍵
1 tablespoon rice flour 🌾

Steps:
1. Mix green tea leaves with rice flour.
2. Add a little water if needed for paste.
3. Scrub gently for 2–3 minutes.
4. Rinse off and pat dry.
5. Use once a week.
''',
      remedies: [],
      imageAsset: 'assets/images/green_tea_scrub.jpg',
    ),
    TipItem(
      title: "Carrot & Honey Anti-Aging Mask\nCategory: Anti-Aging / Nourishing",
      description: '''
Ingredients:
2 tablespoons boiled & mashed carrot 🥕
1 tablespoon honey 🍯

Steps:
1. Mix mashed carrot and honey.
2. Apply on face for 20 minutes.
3. Rinse with warm water.
4. Use once a week.
''',
      remedies: [],
      imageAsset: 'assets/images/carrot_honey.jpg',
    ),
    TipItem(
      title: "Multani Mitti & Rose Water Purifying Pack\nCategory: Oily / Acne-Prone Skin",
      description: '''
Ingredients:
2 tablespoons multani mitti (Fuller’s Earth) 🧱
Rose water (enough to make a paste) 🌹

Steps:
1. Mix multani mitti and rose water into a smooth paste.
2. Apply a layer on your face avoiding the eyes.
3. Leave for 15–20 minutes or until semi-dry.
4. Rinse off with cold water.
5. Use 2 times a week.
''',
      remedies: [],
      imageAsset: 'assets/images/multani_mitti.jpg',
    ),
    TipItem(
      title: "Avocado & Olive Oil Moisture Mask\nCategory: Dry Skin",
      description: '''
Ingredients:
2 tablespoons mashed ripe avocado 🥑
1 teaspoon olive oil 🫒

Steps:
1. Combine avocado and olive oil in a bowl.
2. Apply generously on the face.
3. Let it sit for 20 minutes.
4. Rinse off with lukewarm water.
5. Use once a week for soft, supple skin.
''',
      remedies: [],
      imageAsset: 'assets/images/avocado_olive.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Skincare Tips & Remedies"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.teal.shade50,
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: skincareTips.length,
        itemBuilder: (context, index) {
          final tip = skincareTips[index];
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
                    child: Image.asset(
                      tip.imageAsset,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 180,
                        color: Colors.grey[300],
                        child: Icon(Icons.image_not_supported, size: 64, color: Colors.grey[600]),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    tip.title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal.shade700),
                  ),
                  SizedBox(height: 8),
                  Text(
                    tip.description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[800]),
                  ),
                  // Remedies list is empty now, so no need to show them
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          "Healthy skin is beautiful skin!",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.teal.shade800, fontStyle: FontStyle.italic),
        ),
      ),
    );
  }
}
