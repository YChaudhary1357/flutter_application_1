import 'package:flutter/material.dart';
import 'package:flutter_application_1/main.dart' show LandingPage;

// Note: Assuming these files exist in the expected paths for navigation
import 'package:flutter_application_1/screens/nutrition/nutrition.dart';
import 'package:flutter_application_1/screens/workouts.dart';
import 'package:flutter_application_1/screens/diet.dart';
import 'package:flutter_application_1/screens/chat.dart';

// Helper widget for internal navigation links (chips) - Boundary removed
class _NavButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isCurrent;

  const _NavButton({required this.text, this.onPressed, this.isCurrent = false, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: TextButton(
        onPressed: onPressed,
        // Style: Removed border/side for boundary-less look
        style: TextButton.styleFrom(
          backgroundColor: isCurrent ? Theme.of(context).primaryColor.withOpacity(0.1) : Colors.transparent,
          elevation: 0, // Ensure no shadow/material boundary
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isCurrent ? Theme.of(context).primaryColor : Colors.grey[700],
            fontSize: 14,
            fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isPhone = MediaQuery.of(context).size.width < 600;
    final primaryColor = Theme.of(context).primaryColor;

    // Functions to navigate to the different app pages
    void goToPage(Widget page) {
      // NOTE: Using pushReplacement ensures the Dashboard stays clean when navigating away
      // and eliminates the back button if navigating from a screen designed not to return to.
      Navigator.push(context, MaterialPageRoute(builder: (context) => page)); 
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("FitPro Dashboard"),
        backgroundColor: primaryColor,
        // 🔑 SOLUTION: Set automaticallyImplyLeading to false to remove the back arrow.
        automaticallyImplyLeading: false, 
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              // Simulate logout: Pop back to the LandingPage (main.dart)
              // If Dashboard is the root, Navigator.pop() won't do anything.
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isPhone ? 12.0 : 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Navigation Panel (Scrollable Chips) ---
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children:[
                  Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                          children: [
                            _NavButton(text: 'Nutrition', onPressed: (){
                              // print('NAvigating to Nutrition');
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>const NutritionPage()));
                            }),
                            _NavButton(text: 'AI Coach',onPressed: () {
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>const ChatPage()));
                            }),
                            _NavButton(text: 'Workouts',onPressed: (){
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>const WorkoutPage()));
                            }),
                            _NavButton(text: 'Diet Plans', onPressed: (){
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>const DietPage()));
                            }),
                            _NavButton(text: 'Dashboard', onPressed: (){
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>const DashboardPage()));
                            }),
                          ],
                        ),
                      ),
                      ),
                      
                      //  _NavButton(text: 'Logout', onPressed: () {
                      //            Navigator.push(context,MaterialPageRoute(builder: (context)=> LandingPage()));
                      //       }),
                          ],
                      ),
            ),
            const SizedBox(height: 20),

            // --- 1) Step Count Card (Full Width) ---
            _StatCard(
              title: "Step Count",
              value: "8,540",
              target: "10K Goal",
              icon: Icons.directions_run,
              color: Colors.blue,
              progress: 0.85,
            ),

            const SizedBox(height: 16),

            // --- 2) Sleep Record Card (Full Width) ---
            _StatCard(
              title: "Sleep Record",
              value: "7h 30m",
              target: "8h Goal",
              icon: Icons.king_bed,
              color: Colors.purple,
              progress: 0.94,
            ),

            const SizedBox(height: 16),

            // --- 3) User Weight Card (Full Width) ---
            _VitalsCard(
              title: "Weight",
              value: "75.2 kg",
              icon: Icons.scale,
              color: Colors.orange,
            ),

            const SizedBox(height: 16),

            // --- 4 & 5) User Height and Age Card (Full Width) ---
            _VitalsCard(
              title: "Height / Age",
              value: "178 cm / 35",
              icon: Icons.person,
              color: Colors.green,
            ),

            const SizedBox(height: 24),

            // --- 6) Medical Conditions card (Full Width) ---
            _MedicalConditionsCard(),

            const SizedBox(height: 16),

            // --- 7) Emergency Contact card (Full Width) ---
            _EmergencyContactCard(),

            const SizedBox(height: 24),

            // --- 8: Leaderboard Card (Full Width) ---
            _LeaderboardCard(),
          ],
        ),
      ),
    );
  }
}

// --- Dashboard Helper Widgets (Unchanged) ---

// Card with Progress Bar for trackable metrics (Step Count, Sleep)
class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String target;
  final IconData icon;
  final Color color;
  final double progress;

  const _StatCard({
    required this.title,
    required this.value,
    required this.target,
    required this.icon,
    required this.color,
    required this.progress,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine the card's background color based on theme
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? Theme.of(context).cardColor : Colors.white;

    return Card(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 14, color: isDark ? Colors.grey[400] : Colors.grey),
                ),
                Icon(icon, color: color, size: 24),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.bodyLarge?.color),
            ),
            const SizedBox(height: 8),
            Text(
              target,
              style: TextStyle(fontSize: 12, color: color),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              backgroundColor: isDark ? Colors.grey[700] : Colors.grey[200],
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}

// Simple Vitals Card for static user data (Weight, Height, Age)
class _VitalsCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _VitalsCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? Theme.of(context).cardColor : Colors.white;

    return Card(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(fontSize: 14, color: isDark ? Colors.grey[400] : Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.bodyLarge?.color),
            ),
          ],
        ),
      ),
    );
  }
}

class _MedicalConditionsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? Theme.of(context).cardColor : Colors.white;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Card(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Medical Conditions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
            ),
            Divider(color: isDark ? Colors.grey[600] : null),
            _InfoRow(label: "Conditions", value: "None reported"),
            _InfoRow(label: "Allergies", value: "Pollen, Peanuts"),
            const SizedBox(height: 16), // Replaced Spacer with fixed space for stack consistency
            Center(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit, size: 18),
                label: const Text("Update Health Info"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).primaryColor,
                  side: BorderSide(color: Theme.of(context).primaryColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmergencyContactCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: isDark ? Colors.red[900]?.withOpacity(0.3) : Colors.red[50], // Theme adaptation
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Emergency Contact",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
            ),
            Divider(color: isDark ? Colors.red[700] : null),
            _InfoRow(label: "Name", value: "Jane Doe"),
            _InfoRow(label: "Relationship", value: "Spouse"),
            _InfoRow(label: "Phone", value: "+1 (555) 123-4567"),
            const SizedBox(height: 16), // Replaced Spacer with fixed space for stack consistency
            Center(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.call, size: 18),
                label: const Text("Call"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$label:",
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          Text(
            value,
            style: TextStyle(
              color: isDark ? Colors.white70 : Theme.of(context).textTheme.bodyLarge?.color,
            ),
          ),
        ],
      ),
    );
  }
}

// 8) Leaderboard Card
class _LeaderboardCard extends StatelessWidget {
  final List<Map<String, dynamic>> leaderboardData = const [
    {"name": "You", "steps": 8540, "rank": 1},
    {"name": "Alex", "steps": 7901, "rank": 2},
    {"name": "Sarah", "steps": 6250, "rank": 3},
    {"name": "Mark", "steps": 4890, "rank": 4},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? Theme.of(context).cardColor : Colors.white;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final primaryColor = Theme.of(context).primaryColor;

    return Card(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Daily Steps Leaderboard 🏆",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
            ),
            Divider(color: isDark ? Colors.grey[600] : null),
            ...leaderboardData.map((user) {
              final isCurrentUser = user['name'] == 'You';
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: isCurrentUser ? primaryColor : Colors.grey[400],
                  child: Text(
                    "${user['rank']}",
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(
                  user['name'],
                  style: TextStyle(
                    fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.normal,
                    color: textColor,
                  ),
                ),
                trailing: Text(
                  "${user['steps']} steps",
                  style: TextStyle(
                    fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.normal,
                    color: isCurrentUser ? primaryColor : textColor,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 0),
              );
            }).toList(),
            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: () {},
                child: Text("View Full Leaderboard", style: TextStyle(color: primaryColor)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
