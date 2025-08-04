import 'package:flutter/material.dart';

class TipItem {
  final String title;
  final String description;
  final List<String> remedies; // Here I use category as a single-item list for display
  final String imageAsset;

  TipItem({
    required this.title,
    required this.description,
    required this.remedies,
    required this.imageAsset,
  });
}

class HaircarePage extends StatelessWidget {
  final List<TipItem> haircareTips = [
    TipItem(
      title: "Coconut Oil & Curry Leaves for Hair Growth",
      description:
      "Ingredients:\n"
          "2 tablespoons coconut oil 🥥\n"
          "10–15 fresh curry leaves 🌿\n\n"
          "Steps:\n"
          "Heat coconut oil in a pan and add curry leaves.\n"
          "Let it simmer until leaves turn black.\n"
          "Cool and strain the oil.\n"
          "Massage into the scalp and hair roots.\n"
          "Leave overnight or for at least 1 hour.\n"
          "Wash off with mild shampoo.\n"
          "Use 2–3 times a week.",
      remedies: ["Hair Growth"],
      imageAsset: 'assets/images/coconut_curry_leaves.jpg',
    ),
    TipItem(
      title: "Egg & Olive Oil Hair Pack",
      description:
      "Ingredients:\n"
          "1 whole egg 🥚\n"
          "2 tablespoons olive oil 🫒\n\n"
          "Steps:\n"
          "Whisk the egg and olive oil together.\n"
          "Apply the mixture to scalp and hair length.\n"
          "Cover with a shower cap.\n"
          "Leave on for 30 minutes.\n"
          "Rinse with cold water and mild shampoo.\n"
          "Use once a week.",
      remedies: ["Hair Strengthening / Nourishment"],
      imageAsset: 'assets/images/egg_olive_oil.jpg',
    ),
    TipItem(
      title: "Fenugreek (Methi) & Yogurt Mask",
      description:
      "Ingredients:\n"
          "2 tablespoons fenugreek seeds\n"
          "3 tablespoons yogurt 🥛\n\n"
          "Steps:\n"
          "Soak fenugreek seeds overnight.\n"
          "Grind them into a paste and mix with yogurt.\n"
          "Apply to scalp and roots.\n"
          "Leave for 30–40 minutes.\n"
          "Rinse with water or mild shampoo.\n"
          "Apply once a week.",
      remedies: ["Dandruff / Hair Fall"],
      imageAsset: 'assets/images/fenugreek_yogurt.jpg',
    ),
    TipItem(
      title: "Lemon Juice & Aloe Vera for Dandruff",
      description:
      "Ingredients:\n"
          "1 tablespoon lemon juice 🍋\n"
          "2 tablespoons aloe vera gel 🌿\n\n"
          "Steps:\n"
          "Mix lemon juice and aloe vera gel thoroughly.\n"
          "Apply to the scalp only.\n"
          "Let it sit for 20 minutes.\n"
          "Rinse with lukewarm water.\n"
          "Use 1–2 times a week.",
      remedies: ["Dandruff / Scalp Cleansing"],
      imageAsset: 'assets/images/lemon_aloe_vera.jpg',
    ),
    TipItem(
      title: "Onion Juice for Hair Regrowth",
      description:
      "Ingredients:\n"
          "1 medium onion 🧅\n\n"
          "Steps:\n"
          "Blend the onion and extract its juice.\n"
          "Apply juice to the scalp using a cotton ball.\n"
          "Leave for 30 minutes.\n"
          "Rinse off with shampoo (add lemon juice to reduce smell).\n"
          "Use twice a week.",
      remedies: ["Hair Growth"],
      imageAsset: 'assets/images/onion_juice.jpg',
    ),
    TipItem(
      title: "Banana & Honey Conditioning Mask",
      description:
      "Ingredients:\n"
          "1 ripe banana 🍌\n"
          "1 tablespoon honey 🍯\n\n"
          "Steps:\n"
          "Mash banana and mix with honey until smooth.\n"
          "Apply to damp hair from root to tip.\n"
          "Cover hair with a shower cap.\n"
          "Leave for 30–40 minutes.\n"
          "Rinse thoroughly with water.\n"
          "Use weekly for best results.",
      remedies: ["Dry & Frizzy Hair"],
      imageAsset: 'assets/images/banana_honey.jpg',
    ),
    TipItem(
      title: "Amla (Indian Gooseberry) Hair Oil",
      description:
      "Ingredients:\n"
          "2 tablespoons amla powder or crushed fresh amla\n"
          "3 tablespoons coconut oil 🥥\n\n"
          "Steps:\n"
          "Heat coconut oil and add amla.\n"
          "Let it simmer for 5 minutes.\n"
          "Cool, strain, and store in a bottle.\n"
          "Apply and massage on the scalp.\n"
          "Leave overnight or 1 hour before washing.\n"
          "Use 2 times a week.",
      remedies: ["Premature Graying / Strengthening"],
      imageAsset: 'assets/images/amla_oil.jpg',
    ),
    TipItem(
      title: "Castor Oil & Almond Oil Blend",
      description:
      "Ingredients:\n"
          "1 tablespoon castor oil\n"
          "1 tablespoon almond oil 🌰\n\n"
          "Steps:\n"
          "Mix both oils and warm slightly.\n"
          "Massage into scalp and hair length.\n"
          "Leave overnight or for at least 2 hours.\n"
          "Wash with shampoo.\n"
          "Use once a week.",
      remedies: ["Thick Hair / Hair Growth"],
      imageAsset: 'assets/images/castor_almond_oil.jpg',
    ),
    TipItem(
      title: "Green Tea Rinse",
      description:
      "Ingredients:\n"
          "1 green tea bag\n"
          "1 cup hot water\n\n"
          "Steps:\n"
          "Steep green tea bag in hot water for 5–10 mins.\n"
          "Let it cool to room temperature.\n"
          "After shampooing, use green tea as the final rinse.\n"
          "Do not wash off.\n"
          "Repeat 2–3 times a week.",
      remedies: ["Hair Fall Control"],
      imageAsset: 'assets/images/green_tea_rinse.jpg',
    ),
    TipItem(
      title: "Hibiscus Flower & Yogurt Mask",
      description:
      "Ingredients:\n"
          "3–4 hibiscus flowers 🌺\n"
          "2 tablespoons yogurt 🥛\n\n"
          "Steps:\n"
          "Grind the hibiscus flowers into a paste.\n"
          "Mix with yogurt to form a mask.\n"
          "Apply to scalp and hair.\n"
          "Leave for 30–40 minutes.\n"
          "Wash with lukewarm water.\n"
          "Use weekly.",
      remedies: ["Hair Shine / Scalp Health"],
      imageAsset: 'assets/images/hibiscus_yogurt.jpeg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Haircare Tips & Remedies"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.deepPurple.shade50,
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: haircareTips.length,
        itemBuilder: (context, index) {
          final tip = haircareTips[index];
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
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple.shade700),
                  ),
                  SizedBox(height: 8),
                  Text(
                    tip.description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 12),
                  Text("Category:", style: TextStyle(fontWeight: FontWeight.w600)),
                  ...tip.remedies.map((remedy) => Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle_outline, color: Colors.deepPurple, size: 20),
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
          "Healthy scalp, healthy hair!",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.deepPurple.shade800, fontStyle: FontStyle.italic),
        ),
      ),
    );
  }
}
