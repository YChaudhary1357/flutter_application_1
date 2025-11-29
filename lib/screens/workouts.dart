import 'package:flutter/material.dart';
class WorkoutPage extends StatefulWidget {
  const WorkoutPage({Key? key}) : super(key: key);

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int activeTab = 0;

  final recentWorkouts = [
    {
      "name": "Morning Run",
      "type": "Cardio",
      "duration": "30 min",
      "caloriesBurned": 320,
      "date": "Today, 7:30 AM",
      "icon": Icons.directions_run,
      "color": Colors.orange,
    },
    {
      "name": "Upper Body Strength",
      "type": "Strength",
      "duration": "45 min",
      "caloriesBurned": 280,
      "date": "Yesterday, 6:00 PM",
      "icon": Icons.fitness_center,
      "color": Colors.blue,
    },
    {
      "name": "Yoga Session",
      "type": "Flexibility",
      "duration": "60 min",
      "caloriesBurned": 180,
      "date": "2 days ago, 8:00 AM",
      "icon": Icons.self_improvement,
      "color": Colors.purple,
    },
  ];

  final suggestedWorkouts = [
    {
      "name": "HIIT Cardio",
      "type": "Cardio",
      "duration": "20 min",
      "caloriesBurned": 300,
      "difficulty": "High",
      "icon": Icons.local_fire_department,
      "color": Colors.red,
    },
    {
      "name": "Lower Body Strength",
      "type": "Strength",
      "duration": "40 min",
      "caloriesBurned": 250,
      "difficulty": "Medium",
      "icon": Icons.fitness_center,
      "color": Colors.blue,
    },
    {
      "name": "Stretching Routine",
      "type": "Flexibility",
      "duration": "15 min",
      "caloriesBurned": 80,
      "difficulty": "Low",
      "icon": Icons.accessibility_new,
      "color": Colors.green,
    },
  ];

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {
        activeTab = _tabController.index;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _workoutCard(Map<String, dynamic> workout) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: workout["color"].withOpacity(0.18),
          child: Icon(workout["icon"], color: workout["color"]),
        ),
        title: Text(workout["name"], style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${workout["type"]} • ${workout["duration"]} • ${workout["caloriesBurned"]} cal'),
            Text(workout["date"], style: TextStyle(fontSize: 12, color: Colors.grey[500])),
          ],
        ),
      ),
    );
  }

  Widget _suggestedWorkoutCard(Map<String, dynamic> workout) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: workout["color"].withOpacity(0.15),
          child: Icon(workout["icon"], color: workout["color"]),
        ),
        title: Text('${workout["name"]}'),
        subtitle: Row(
          children: [
            Icon(Icons.schedule, size: 14, color: Colors.grey[600]),
            SizedBox(width: 3),
            Text('${workout["duration"]}   ', style: TextStyle(fontSize: 12)),
            Icon(Icons.local_fire_department, size: 14, color: Colors.red),
            SizedBox(width: 3),
            Text('${workout["caloriesBurned"]} cal   ', style: TextStyle(fontSize: 12)),
            Icon(Icons.trending_up, size: 14, color: Colors.green),
            SizedBox(width: 3),
            Text('${workout["difficulty"]} intensity', style: TextStyle(fontSize: 12)),
          ],
        ),
        trailing: ElevatedButton(
          child: Text("Start"),
          style: ElevatedButton.styleFrom(
            backgroundColor:  Color.fromARGB(255, 21, 198, 88),
          ),
          onPressed: () {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isPhone = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: Text("Workout Tracking"),
        backgroundColor: Color.fromARGB(255, 21, 198, 88),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isPhone ? 12.0 : 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TabBar(
              controller: _tabController,
              indicatorColor: Colors.green,
              labelColor: Colors.green,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(icon: Icon(Icons.history), text: "History"),
                Tab(icon: Icon(Icons.add), text: "Log Workout"),
                Tab(icon: Icon(Icons.lightbulb), text: "Suggested"),
              ],
            ),
            SizedBox(
              height: 500,
              child: TabBarView(
                controller: _tabController,
                children: [
                  // History Tab
                  ListView(
                    padding: EdgeInsets.only(top: 8),
                    children: [
                      ...recentWorkouts.map(_workoutCard),
                      TextButton(
                        onPressed: () {},
                        style:OutlinedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 21, 198, 88)
    ),
                        child: Text("View All Workouts", style: TextStyle(color: Colors.purple)),
                      )
                    ],
                  ),
                  // Log Workout Tab
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Column(
                        children: [
                          _WorkoutInputField(label: "Workout Name", hint: "e.g., Morning Run"),
                          _WorkoutInputField(label: "Workout Type", hint: "e.g., Cardio, Strength"),
                          _WorkoutInputField(label: "Duration (min)", isNumber: true, hint: "30"),
                          _WorkoutInputField(label: "Calories Burned", isNumber: true, hint: "250"),
                          _WorkoutInputField(
                            label: "Notes",
                            hint: "Any additional details about your workout",
                          ),
                          SizedBox(height: 9),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              child: Text("Log Workout"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color.fromARGB(255, 21, 198, 88),
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Suggested Tab
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            "Based on your goals and previous workouts, here are some suggestions for you:",
                            style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                          ),
                          SizedBox(height: 6),
                          ...suggestedWorkouts.map(_suggestedWorkoutCard).toList(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Weekly Summary
            SizedBox(height: 8),
            Card(
              elevation: 2,
              margin: EdgeInsets.symmetric(vertical: 3),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text("Weekly Summary", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                    SizedBox(height: 35),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _SummaryBox(label: "Total", value: "5"),
                        _SummaryBox(label: "Calories", value: "1,450"),
                        _SummaryBox(label: "Active Time", value: "3.5h"),
                      ],
                    ),
                    SizedBox(height: 9),
                    Text("Activity by Day", style: TextStyle(fontWeight: FontWeight.w500)),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: ["M", "T", "W", "T", "F", "S", "S"]
                          .map((d) => Text(d, style: TextStyle(fontSize: 11, color: Colors.grey[600])))
                          .toList(),
                    ),
                    SizedBox(height: 3),
                    Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  crossAxisAlignment: CrossAxisAlignment.end, // aligns children to bottom
  children: [30, 45, 60, 0, 90, 60, 0].map((height) {
    final barHeight = height > 0 ? (height / 90 * 50) : 9;
     return Container(
      width: 16,
      height: 50, // fixed height container for bar space
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: 16,
          height: barHeight.toDouble(),
          decoration: BoxDecoration(
            color: height > 0 ? Colors.green[500] : Colors.grey,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }).toList(),
),

                  ],
                ),
              ),
            ),
            // Active Challenges
            Card(
              elevation: 2,
              margin: EdgeInsets.symmetric(vertical: 7),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text("Active Challenges", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                    SizedBox(height: 7),
                    _ChallengeBar(
                      title: "10K Steps Daily",
                      progress: 0.43,
                      status: "3/7 days",
                    ),
                    SizedBox(height: 7),
                    _ChallengeBar(
                      title: "Workout Streak",
                      progress: 0.5,
                      status: "5 days",
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 21, 198, 88)
    ),
                        child: Text("Join New Challenge"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkoutInputField extends StatelessWidget {
  final String label;
  final String? hint;
  final bool isNumber;
  const _WorkoutInputField({required this.label, this.hint, this.isNumber = false, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: TextField(
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint ?? "",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
        ),
      ),
    );
  }
}

class _SummaryBox extends StatelessWidget {
  final String label, value;
  const _SummaryBox({required this.label, required this.value, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      ],
    );
  }
}

class _ChallengeBar extends StatelessWidget {
  final String title, status;
  final double progress;
  const _ChallengeBar({required this.title, required this.progress, required this.status, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final percent = (progress.clamp(0, 1) * 100).toInt();
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Column(
        children: [
          Row(
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
              Spacer(),
              Text(status, style: TextStyle(color: Colors.green[700], fontSize: 13, fontWeight: FontWeight.w500)),
            ],
          ),
          SizedBox(height: 4),
          Stack(
            children: [
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              Container(
                height: 8,
                width: percent.toDouble(),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
