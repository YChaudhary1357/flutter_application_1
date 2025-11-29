import 'package:flutter/material.dart';

class DietPage extends StatefulWidget {
  const DietPage({Key? key}) : super(key: key);

  @override
  State<DietPage> createState() => _DietPageState();
}

class _DietPageState extends State<DietPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> dietPlans = [
    {
      "id": 1,
      "name": "High Protein Weight Loss",
      "description": "Designed for active individuals looking to lose weight while maintaining muscle mass.",
      "calories": 1800,
      "protein": 150,
      "carbs": 120,
      "fat": 60,
      "image": "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=300&h=200&q=80",
      "tags": ["High Protein", "Weight Loss", "Muscle Maintenance"],
    },
    {
      "id": 2,
      "name": "Mediterranean Diet",
      "description": "Heart-healthy eating plan based on typical foods and recipes of Mediterranean-style cooking.",
      "calories": 2000,
      "protein": 100,
      "carbs": 220,
      "fat": 70,
      "image": "https://images.unsplash.com/photo-1498837167922-ddd27525d352?auto=format&fit=crop&w=300&h=200&q=80",
      "tags": ["Heart Healthy", "Balanced", "Anti-inflammatory"],
    },
    {
      "id": 3,
      "name": "Vegetarian Muscle Builder",
      "description": "Plant-based diet focused on building muscle and strength without animal products.",
      "calories": 2400,
      "protein": 130,
      "carbs": 280,
      "fat": 65,
      "image": "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=300&h=200&q=80",
      "tags": ["Vegetarian", "Muscle Building", "Plant-based"],
    },
  ];

  final List<Map<String, dynamic>> mealIdeas = [
    {
      "id": 1,
      "name": "Protein-Packed Breakfast Bowl",
      "description": "Greek yogurt with berries, nuts, and a drizzle of honey.",
      "calories": 320,
      "protein": 25,
      "carbs": 30,
      "fat": 12,
      "image": "https://images.unsplash.com/photo-1511690656952-34342bb7c2f2?auto=format&fit=crop&w=200&h=150&q=80",
      "mealType": "Breakfast",
    },
    {
      "id": 2,
      "name": "Grilled Chicken Salad",
      "description": "Grilled chicken breast with mixed greens, avocado, and light vinaigrette.",
      "calories": 380,
      "protein": 35,
      "carbs": 15,
      "fat": 18,
      "image": "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=200&h=150&q=80",
      "mealType": "Lunch",
    },
    {
      "id": 3,
      "name": "Salmon with Roasted Vegetables",
      "description": "Baked salmon fillet with a variety of roasted seasonal vegetables.",
      "calories": 420,
      "protein": 32,
      "carbs": 25,
      "fat": 22,
      "image": "https://images.unsplash.com/photo-1467003909585-2f8a72700288?auto=format&fit=crop&w=200&h=150&q=80",
      "mealType": "Dinner",
    },
    {
      "id": 4,
      "name": "Yogurt-Berry Splash Smoothie",
      "description": "Blend Greek-Yogurt,Blueberries and rasberries,with Honey(optional).",
      "calories": 220,
      "protein": 25,
      "carbs": 20,
      "fat": 5,
      "image": "https://images.unsplash.com/photo-1618798513386-fedeb5c30d39?q=80&w=928&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "mealType": "Snack",
    },
  ];

  String activeTab = "recommended";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {
        activeTab = _tabController.index == 0
            ? "recommended"
            : _tabController.index == 1
                ? "popular"
                : "vegetarian";
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get selectedDietPlans {
    if (activeTab == "recommended") {
      return dietPlans;
    } else if (activeTab == "popular") {
      return dietPlans.sublist(1);
    } else {
      return [dietPlans[2]];
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPhone = MediaQuery.of(context).size.width < 600;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Diet Recommendations"),
        backgroundColor:Color.fromARGB(255, 21, 198, 88),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isPhone ? 12 : 24,
          vertical: 12,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Diet Plans List - takes 65% width on tablet, full width on phone
            Expanded(
              flex: isPhone ? 0 : 65,
              child: Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              "Diet Plans",
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.filter_alt),
                            label: const Text("Filter"),
                          ),
                        ],
                      ),
                      TabBar(
                        controller: _tabController,
                        labelColor: Colors.green[700],
                        unselectedLabelColor: Colors.grey,
                        indicatorColor: Colors.green,
                        tabs: const [
                          Tab(text: "Recommended", icon: Icon(Icons.favorite)),
                          Tab(text: "Popular", icon: Icon(Icons.restaurant_menu)),
                          Tab(text: "Vegetarian", icon: Icon(Icons.eco)),
                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            _DietPlanList(plans: dietPlans),
                            _DietPlanList(plans: dietPlans.sublist(1)),
                            _DietPlanList(plans: [dietPlans[2]]),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: isPhone ? 0 : 16),
            // Meal Ideas & Tips - takes 35% width on tablet, full width below on phone
            Expanded(
              flex: isPhone ? 0 : 35,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Card(
                      elevation: 3,
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Meal Ideas",
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            ...mealIdeas.map((meal) => _MealIdeaCard(meal: meal)).toList(),
                            OutlinedButton(
                              onPressed: () {},
                              child: const Text("View More Meal Ideas"),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Card(
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Nutritional Tips",
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            _TipItem(
                              title: "Hydration Reminder",
                              description: "Aim for 8 glasses of water daily to stay properly hydrated.",
                            ),
                            _TipItem(
                              title: "Protein Timing",
                              description:
                                  "Consume protein within 30 minutes after your workout for optimal recovery.",
                            ),
                            _TipItem(
                              title: "Balanced Meals",
                              description:
                                  "Include protein, complex carbs, and healthy fats in each meal for balanced nutrition.",
                            ),
                            ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.arrow_right_alt),
                              label: const Text("Get Personalized Tips"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],          
        ),
      ),
    );
  }
}

class _DietPlanList extends StatelessWidget {
  final List<Map<String, dynamic>> plans;
  const _DietPlanList({required this.plans, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (plans.isEmpty) {
      return const Center(child: Text("No Diet Plans available"));
    }
    return ListView.builder(
      itemCount: plans.length,
      itemBuilder: (context, index) {
        final plan = plans[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          elevation: 1,
          child: ListTile(
            leading:
                Image.network(plan['image'], width: 80, fit: BoxFit.cover),
            title: Text(plan['name']),
            subtitle: Text(plan['description']),
            isThreeLine: true,
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("${plan['calories']} cal", style: const TextStyle(fontSize: 12)),
                Text(
                  "P: ${plan['protein']}g  C: ${plan['carbs']}g  F: ${plan['fat']}g",
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),
        );
      },
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
    );
  }
}

class _MealIdeaCard extends StatelessWidget {
  final Map<String, dynamic> meal;
  const _MealIdeaCard({required this.meal, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Image.network(meal['image'], width: 100, height: 80, fit: BoxFit.cover),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    meal['mealType'],
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Text(
                    meal['description'],
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("P: ${meal['protein']}g",
                          style: const TextStyle(fontSize: 10, color: Colors.grey)),
                      Text("C: ${meal['carbs']}g",
                          style: const TextStyle(fontSize: 10, color: Colors.grey)),
                      Text("F: ${meal['fat']}g",
                          style: const TextStyle(fontSize: 10, color: Colors.grey)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text("${meal['calories']} cal",
                            style: const TextStyle(fontSize: 10, color: Colors.green)),
                      ),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _TipItem extends StatelessWidget {
  final String title;
  final String description;
  const _TipItem({required this.title, required this.description, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        ListTile(
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          trailing: const Icon(Icons.chevron_right, color: Colors.grey),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child:
                Text(description, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ),
        )
      ],
    );
  }
}
