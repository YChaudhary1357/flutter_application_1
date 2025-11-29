import 'package:flutter/material.dart';

class NutritionPage extends StatelessWidget {
  const NutritionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isPhone = MediaQuery.of(context).size.width < 600;
    final meals = [
      {
        "name": "Breakfast",
        "time": "8:00 AM",
        "calories": 250,
        "details": "Oats, banana, almonds",
        "icon": Icons.breakfast_dining
      },
      {
        "name": "Lunch",
        "time": "1:00 PM",
        "calories": 530,
        "details": "Brown rice, lentils, salad",
        "icon": Icons.lunch_dining
      },
      {
        "name": "Snack",
        "time": "4:00 PM",
        "calories": 120,
        "details": "Apple, nuts",
        "icon": Icons.fastfood
      },
      {
        "name": "Dinner",
        "time": "8:00 PM",
        "calories": 410,
        "details": "Grilled chicken, veggies",
        "icon": Icons.dinner_dining
      },
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("Nutrition Tracker"),
        backgroundColor: Color.fromARGB(255, 21, 198, 88),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: isPhone ? 10 : 24, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Overview summary
              Card(
                color: Colors.green[50],
                elevation: 2,
                margin: EdgeInsets.symmetric(vertical: 8),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Today's Summary",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: isPhone ? 18 : 21,
                              color: Colors.green[900])),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _NutritionStat(label: "Meals", value: "${meals.length}"),
                          _NutritionStat(label: "Total Calories", value: "1,310"),
                          _NutritionStat(label: "Water", value: "1.5L"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              // Meal cards
              Column(
                children: [
                  ...meals.map((meal) => Card(
                        elevation: 2,
                        margin: EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.green[100],
                            child: Icon(meal["icon"] as IconData, color: Colors.green),
                          ),
                          title: Text(meal["name"].toString(), style: TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${meal["time"]} • ${meal["details"]}',
                                  style: TextStyle(fontSize: 12)),
                              Text('${meal["calories"]} cal',
                                  style: TextStyle(fontSize: 13, color: Colors.green[700])),
                            ],
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.edit, color: Colors.grey),
                            onPressed: () {
                              // Implement meal edit
                            },
                          ),
                        ),
                      )),
                ],
              ),
              SizedBox(height: 18),
              ElevatedButton.icon(
                onPressed: () {
                  // Implement add meal action
                },
                icon: Icon(Icons.add),
                label: Text("Log a Meal"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 21, 198, 88),
                  minimumSize: Size(double.infinity, 44),
                  textStyle: TextStyle(fontSize: 16),
                ),
              ),
              SizedBox(height: 18),
              // Water Intake
              Card(
                elevation: 2,
                margin: EdgeInsets.symmetric(vertical: 6),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(Icons.local_drink, color: Colors.blue[400], size: 28),
                      SizedBox(width: 10),
                      Text("Tap here to log your water intake",
                          style: TextStyle(fontSize: 15, color: Colors.grey)),
                      Spacer(),
                      TextButton(
                        onPressed: () {
                          // Implement log water
                        },
                        child: Text("Log Water"),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NutritionStat extends StatelessWidget {
  final String label;
  final String value;
  const _NutritionStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      ],
    );
  }
}
