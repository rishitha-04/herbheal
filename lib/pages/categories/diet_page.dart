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

class DietPage extends StatelessWidget {
  final List<TipItem> dietTips = [
    TipItem(
      title: "Balanced Diet Basics",
      description: "Eat a variety of foods to ensure your body gets all the nutrients it needs.",
      remedies: [
        "Include fruits and vegetables in every meal.",
        "Choose whole grains over refined grains.",
        "Eat lean proteins like beans, chicken, or fish.",
        "Limit sugary snacks and processed foods.",
      ],
      imageAsset: 'assets/images/balanceddiet.jpg',
    ),
    TipItem(
      title: "Boost Immunity",
      description: "Support your immune system with nutrient-rich foods.",
      remedies: [
        "Consume foods rich in vitamin C like citrus fruits.",
        "Include probiotic-rich foods like yogurt.",
        "Stay hydrated with plenty of water.",
        "Limit alcohol and processed foods.",
      ],
      imageAsset: 'assets/images/immunity.jpg',
    ),
    TipItem(
      title: "Healthy Snacking",
      description: "Choose snacks that provide energy and nutrients without excess calories.",
      remedies: [
        "Snack on nuts and seeds instead of chips.",
        "Use fresh fruit or veggie sticks with hummus.",
        "Avoid sugary drinks and candy.",
        "Plan your snacks to avoid overeating.",
      ],
      imageAsset: 'assets/images/snacks.jpg',
    ),

    // Detailed diet tips from your list start here:

    TipItem(
      title: "Glowing Skin Diet Drink – Carrot Beet Detox",
      description: "Rich in antioxidants and vitamin A, purifies blood and enhances skin tone.",
      remedies: [
        "Ingredients: 1 small beetroot (peeled & chopped), 1 medium carrot (peeled & chopped), ½ apple (optional), ½ lemon, 1 glass water",
        "Blend beetroot, carrot, and apple with water until smooth.",
        "Strain (optional) and squeeze in lemon juice.",
        "Drink on an empty stomach 3–4 times a week.",
        "Benefits: Rich in antioxidants and vitamin A, purifies blood and enhances skin tone.",
      ],
      imageAsset: 'assets/images/carrot_beet_detox.jpg',
    ),
    TipItem(
      title: "Cucumber Mint Water",
      description: "Keeps skin hydrated, flushes out toxins, and reduces inflammation.",
      remedies: [
        "Ingredients: 1 cucumber (sliced), a few mint leaves, 1–2 liters of water",
        "Add cucumber slices and mint leaves to a pitcher of water.",
        "Let it infuse for 2–3 hours in the fridge.",
        "Sip throughout the day.",
        "Benefits: Hydrates skin, flushes toxins, reduces inflammation.",
      ],
      imageAsset: 'assets/images/cucumber_mint_water.jpg',
    ),
    TipItem(
      title: "Iron-Rich Green Smoothie",
      description: "Supports hair growth and reduces hair thinning with iron and omega-3.",
      remedies: [
        "Ingredients: A handful of spinach or kale, 1 banana, 1 tablespoon flaxseeds, ½ cup yogurt or almond milk",
        "Blend all ingredients into a smoothie.",
        "Consume as breakfast or post-workout drink.",
        "Drink 3–4 times a week.",
        "Benefits: Iron and omega-3 support hair strength and reduce hair fall.",
      ],
      imageAsset: 'assets/images/green_smoothie.jpg',
    ),
    TipItem(
      title: "Amla (Indian Gooseberry) Juice",
      description: "Strengthens hair roots, boosts collagen, and improves digestion.",
      remedies: [
        "Ingredients: 2 tablespoons amla juice, ½ cup lukewarm water, 1 teaspoon honey (optional)",
        "Mix amla juice with lukewarm water and honey.",
        "Drink early in the morning on an empty stomach.",
        "Benefits: High vitamin C content, improves hair and skin health.",
      ],
      imageAsset: 'assets/images/amla_juice.jpg',
    ),
    TipItem(
      title: "Antioxidant Fruit Bowl",
      description: "Fights free radicals and prevents premature aging.",
      remedies: [
        "Ingredients: ½ cup berries (blueberries, strawberries, etc.), ½ sliced kiwi, 1 tablespoon chia seeds, a handful of almonds or walnuts",
        "Mix all fruits and nuts in a bowl.",
        "Add chia seeds on top.",
        "Eat as a mid-morning or evening snack.",
        "Benefits: Antioxidants rejuvenate skin and slow aging.",
      ],
      imageAsset: 'assets/images/antioxidant_fruit_bowl.jpg',
    ),
    TipItem(
      title: "Papaya Digestive Salad",
      description: "Improves digestion and clears acne from within.",
      remedies: [
        "Ingredients: 1 cup ripe papaya (cubed), a pinch of black salt, ½ teaspoon lemon juice",
        "Mix papaya cubes with black salt and lemon juice.",
        "Eat post-lunch or as an evening snack.",
        "Benefits: Enhances digestion, clears skin.",
      ],
      imageAsset: 'assets/images/papaya_salad.jpg',
    ),
    TipItem(
      title: "Golden Milk (Haldi Doodh)",
      description: "Reduces skin inflammation, improves sleep, and supports healing.",
      remedies: [
        "Ingredients: 1 cup warm milk (dairy or plant-based), ½ teaspoon turmeric powder, a pinch of black pepper, honey (optional)",
        "Mix turmeric and pepper into warm milk.",
        "Add honey if desired.",
        "Drink before bedtime.",
        "Benefits: Anti-inflammatory, boosts immunity and skin repair.",
      ],
      imageAsset: 'assets/images/golden_milk.jpg',
    ),
    TipItem(
      title: "Cinnamon & Honey Water",
      description: "Balances blood sugar, boosts metabolism, and purifies skin.",
      remedies: [
        "Ingredients: 1 cup hot water, ½ teaspoon cinnamon powder, 1 teaspoon honey",
        "Stir cinnamon in hot water and let it steep.",
        "Once warm, add honey.",
        "Drink on an empty stomach in the morning.",
        "Benefits: Metabolism booster and skin purifier.",
      ],
      imageAsset: 'assets/images/cinnamon_honey_water.jpg',
    ),
    TipItem(
      title: "Sweet Potato Snack Bowl",
      description: "Supports collagen production and scalp health.",
      remedies: [
        "Ingredients: 1 medium boiled sweet potato (cubed), a pinch of rock salt, ½ teaspoon lemon juice",
        "Toss sweet potato cubes with salt and lemon juice.",
        "Eat as an evening snack.",
        "Benefits: High beta-carotene content for skin and hair health.",
      ],
      imageAsset: 'assets/images/sweet_potato_snack.jpg',
    ),
    TipItem(
      title: "Daily Superfood Salad",
      description: "Balanced nutrition for internal health and beauty.",
      remedies: [
        "Ingredients: Mixed greens (spinach, lettuce), grated carrot, cucumber slices, boiled chickpeas or kidney beans, lemon juice + olive oil dressing",
        "Toss all ingredients in a large bowl.",
        "Drizzle with lemon-olive oil dressing.",
        "Eat once daily as a meal or side.",
        "Benefits: Comprehensive skin, hair, and body wellness.",
      ],
      imageAsset: 'assets/images/superfood_salad.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Diet Tips & Advice"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.green.shade50,
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: dietTips.length,
        itemBuilder: (context, index) {
          final tip = dietTips[index];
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
                      errorBuilder: (_, __, ___) => Container(
                        height: 180,
                        color: Colors.grey.shade300,
                        child: Center(child: Icon(Icons.image_not_supported, size: 48, color: Colors.grey)),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    tip.title,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green.shade700),
                  ),
                  SizedBox(height: 8),
                  Text(
                    tip.description,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 12),
                  Text("Details:", style: TextStyle(fontWeight: FontWeight.w600)),
                  ...tip.remedies.map((remedy) => Padding(
                    padding: const EdgeInsets.only(top: 6.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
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
          "Good nutrition is the foundation of good health.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.green.shade800, fontStyle: FontStyle.italic),
        ),
      ),
    );
  }
}
