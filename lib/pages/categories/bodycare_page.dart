import 'package:flutter/material.dart';

class TipItem {
  final String title;
  final String description;
  final List<String> remedies;
  final String imageAsset;

  TipItem({
    required this.title,
    required this.description,
    required this.remedies,
    required this.imageAsset,
  });
}

class BodycarePage extends StatelessWidget {
  final List<TipItem> bodycareTips = [
    TipItem(
      title: "Oatmeal & Milk Soothing Body Scrub",
      description: "Dry Skin / Exfoliation",
      remedies: [
        "Grind oatmeal into a coarse powder.",
        "Mix with milk and honey into a thick paste.",
        "Apply to damp skin in circular motions.",
        "Leave on for 10 minutes.",
        "Rinse off with lukewarm water.",
        "Use 2 times a week.",
      ],
      imageAsset: 'assets/images/oatmeal_scrub.jpg', // Suggested image: oatmeal scrub
    ),
    TipItem(
      title: "Gram Flour (Besan) & Turmeric Ubtan",
      description: "Body Glow / Tan Removal",
      remedies: [
        "Mix gram flour, turmeric, and yogurt or rose water into a smooth paste.",
        "Apply to the body before a bath.",
        "Let it dry for 10–15 minutes.",
        "Scrub gently and rinse off.",
        "Repeat 2–3 times a week.",
      ],
      imageAsset: 'assets/images/besan_turmeric_ubtan.jpg', // Suggested image: besan turmeric paste
    ),
    TipItem(
      title: "Coconut Oil & Brown Sugar Scrub",
      description: "Dead Skin Removal",
      remedies: [
        "Mix coconut oil and brown sugar into a gritty paste.",
        "Scrub your body gently during a shower.",
        "Rinse off thoroughly.",
        "Use once a week for soft, glowing skin.",
      ],
      imageAsset: 'assets/images/coconut_sugar_scrub.jpg', // Suggested image: coconut oil and sugar scrub
    ),
    TipItem(
      title: "Lemon & Baking Soda for Dark Knees/Elbows",
      description: "Skin Lightening / Pigmentation",
      remedies: [
        "Mix lemon juice with baking soda.",
        "Gently scrub dark areas (knees, elbows).",
        "Leave on for 10 minutes.",
        "Wash with lukewarm water.",
        "Use twice a week.",
        "⚠ Avoid if you have sensitive skin; always moisturize afterward.",
      ],
      imageAsset: 'assets/images/lemon_baking_soda.jpg', // Suggested image: lemon and baking soda
    ),
    TipItem(
      title: "Rose Water & Glycerin Moisturizer",
      description: "Skin Hydration",
      remedies: [
        "Mix rose water and glycerin in a small bottle.",
        "Shake well and apply after bathing.",
        "Use daily for soft, moisturized skin.",
      ],
      imageAsset: 'assets/images/rosewater_glycerin.jpg', // Suggested image: rose water and glycerin bottle
    ),
    TipItem(
      title: "Orange Peel & Yogurt Body Pack",
      description: "Brightening / De-Tan",
      remedies: [
        "Mix orange peel powder with yogurt.",
        "Apply to hands, arms, neck, and legs.",
        "Leave for 15–20 minutes.",
        "Scrub gently and rinse off.",
        "Use 2–3 times a week.",
      ],
      imageAsset: 'assets/images/orange_yogurt_pack.jpg', // Suggested image: orange peel powder and yogurt
    ),
    TipItem(
      title: "Almond Oil Body Massage",
      description: "Dry Skin / Nourishment",
      remedies: [
        "Warm the almond oil slightly.",
        "Massage it into your skin before bath.",
        "Leave on for 15–20 minutes.",
        "Bathe with a mild soap.",
        "Use 2–3 times a week.",
      ],
      imageAsset: 'assets/images/almond_oil_massage.jpg', // Suggested image: almond oil bottle and massage
    ),
    TipItem(
      title: "Green Tea & Epsom Salt Bath Soak",
      description: "Relaxation / Detox",
      remedies: [
        "Fill your bath with warm water.",
        "Add green tea bags and Epsom salt.",
        "Soak for 20 minutes.",
        "Pat dry and moisturize.",
        "Use once a week to relax muscles and detox skin.",
      ],
      imageAsset: 'assets/images/green_tea_bath.jpg', // Suggested image: green tea bath soak
    ),
    TipItem(
      title: "Yogurt & Turmeric Body Polish",
      description: "Softening / Glowing Skin",
      remedies: [
        "Mix yogurt, turmeric, and rice flour into a paste.",
        "Apply over the body in circular motions.",
        "Let it sit for 10 minutes.",
        "Wash off while scrubbing gently.",
        "Use weekly for smoother skin.",
      ],
      imageAsset: 'assets/images/yogurt_turmeric_polish.jpg', // Suggested image: yogurt turmeric polish
    ),
    TipItem(
      title: "Mint & Cucumber Deodorizing Spray",
      description: "Body Odor",
      remedies: [
        "Blend cucumber and mint, strain the juice.",
        "Mix with rose water.",
        "Store in a spray bottle in the fridge.",
        "Spray underarms and neck after bath.",
        "Use daily for a natural, refreshing scent.",
      ],
      imageAsset: 'assets/images/mint_cucumber_spray.jpg', // Suggested image: cucumber and mint spray bottle
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bodycare Tips & Remedies"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.orange.shade50,
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: bodycareTips.length,
        itemBuilder: (context, index) {
          final tip = bodycareTips[index];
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
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange.shade700),
                  ),
                  SizedBox(height: 8),
                  Text(
                    tip.description,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 12),
                  Text("Steps:", style: TextStyle(fontWeight: FontWeight.w600)),
                  ...tip.remedies.map((remedy) => Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle_outline, color: Colors.orange, size: 20),
                        SizedBox(width: 8),
                        Expanded(child: Text(remedy)),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          "Take care of your body, it’s the only place you have to live!",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.orange.shade800, fontStyle: FontStyle.italic),
        ),
      ),
    );
  }
}
