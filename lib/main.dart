import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/nutrition/nutrition.dart';
import 'package:flutter_application_1/screens/workouts.dart';
import 'package:flutter_application_1/screens/diet.dart';
import 'package:flutter_application_1/screens/chat.dart';
import 'package:flutter_application_1/screens/Signup.dart';
import 'package:flutter_application_1/screens/dashboard.dart';
import 'package:clerk_flutter/clerk_flutter.dart';



// void main() {
//   runApp(
//     ClerkAuth(
//       config: ClerkAuthConfig(
//         publishableKey: 'pk_test_cmVsYXhpbmctc3RhcmZpc2gtNjAuY2xlcmsuYWNjb3VudHMuZGV2JA',
//       ),
//       child: const FitProApp(),
//     ),
//   );
// }

void main() {
  runApp(const FitProApp());
}

// class FitProApp extends StatelessWidget {
//   const FitProApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'FitPro',
//       theme: ThemeData(
//         brightness: Brightness.light,
//         primaryColor: const Color.fromARGB(255, 21, 198, 88),
//         scaffoldBackgroundColor: const Color(0xFFF1F8EC),
//         fontFamily: 'Arial',
//         cardColor: Colors.white,
//       ),
//       darkTheme: ThemeData(
//         brightness: Brightness.dark,
//         primaryColor: const Color.fromARGB(255, 16, 68, 36),
//         scaffoldBackgroundColor: const Color(0xFF111111),
//         fontFamily: 'Arial',
//         cardColor: const Color(0xFF222032),
//       ),
//       themeMode: ThemeMode.system,
//       home: ClerkAuthBuilder(
//         signedInBuilder: (context, authState) => AuthenticatedLandingPage(),
//         signedOutBuilder: (context, authState) => UnauthenticatedLandingPage(),
//       ),
//     );
//   }
// }


class FitProApp extends StatelessWidget {
  const FitProApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitPro',
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Color.fromARGB(255, 21, 198, 88),
        scaffoldBackgroundColor: Color(0xFFF1F8EC),
        fontFamily: 'Arial',
        cardColor: Colors.white,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Color.fromARGB(255, 16, 68, 36),
        scaffoldBackgroundColor: Color(0xFF111111),
        fontFamily: 'Arial',
        cardColor: Color(0xFF222032),
      ),
      themeMode: ThemeMode.system,
      home: LandingPage(),
    );
  }
}
// Navigation Button for Top Bar
class _NavButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  const _NavButton({required this.text,this.onPressed,Key?key}):super(key: key);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.0),
      child: TextButton(
        onPressed: onPressed,
        child: Text(text, style: TextStyle(color: Colors.grey[800], fontSize: 14)),
      ),
    );
  }
}

// class AuthenticatedLandingPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return LandingPage(isAuthenticated: true);
//   }
// }

// // Landing page for unauthenticated users
// class UnauthenticatedLandingPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return LandingPage(isAuthenticated: false);
//   }
// }

class LandingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isPhone = screenWidth < 600;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isPhone ? 10.0 : 24.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.fitness_center, color: Theme.of(context).primaryColor, size: 28),
                      SizedBox(width: 8),  
                      Text(
                        'FitPro',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontSize: isPhone ? 30 : 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      // Navigation as scrollable chips for phones
                      SingleChildScrollView(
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
                      
                    ],
                  ),
                ),
                
                Padding(
                  padding: EdgeInsets.symmetric( horizontal:9),
                  child: isPhone
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Theme.of(context).primaryColor),
                            ),
                            child: Text('Login', style: TextStyle(color: Theme.of(context).primaryColor)),
                          ),
                          SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).primaryColor),
                            child: Text('Sign Up'),
                          ),
                        ],
                      ),
                      // Divider(),
                // Hero Section
                            Text.rich(
                              TextSpan(
                                text: 'Your Personal ',
                                children: [
                                  TextSpan(
                                      text: 'Fitness Journey',
                                      style: TextStyle(color: Theme.of(context).primaryColor)),
                                  TextSpan(text: ' Starts Here'),
                                ],
                              ),
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Track calories, monitor workouts, get AI-powered diet recommendations, and chat with your virtual fitness coach.',
                              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                            ),
                            SizedBox(height: 16),
                            Row(
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                     Navigator.push(context,MaterialPageRoute(builder: (context) => const SignupPage()));
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Theme.of(context).primaryColor),
                                  child: Row(
                                    children: [
                                      Text('Get Started'),
                                      Icon(Icons.arrow_right_alt),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 8),
                                OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    side: BorderSide(color: Theme.of(context).primaryColor),
                                  ),
                                  child: Text('Learn More', style: TextStyle(color: Theme.of(context).primaryColor)),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),
                            Material(
                              elevation: 2,
                              borderRadius: BorderRadius.circular(12),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?auto=format&fit=crop&w=600&h=500&q=80",
                                  height: 190,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text.rich(
                                    TextSpan(
                                      text: 'Your Personal ',
                                      children: [
                                        TextSpan(
                                            text: 'Fitness Journey',
                                            style: TextStyle(color: Theme.of(context).primaryColor)),
                                        TextSpan(text: ' Starts Here'),
                                      ],
                                    ),
                                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 18),
                                  Text(
                                    'Track calories, monitor workouts, get AI-powered diet recommendations, and chat with your virtual fitness coach.',
                                    style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                                  ),
                                  SizedBox(height: 20),
                                  Row(
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {
                                           Navigator.push(context,MaterialPageRoute(builder: (context) => const SignupPage()));
                                        },
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor: Theme.of(context).primaryColor),
                                        child: Row(
                                          children: [
                                            Text('Get Started'),
                                            Icon(Icons.arrow_right_alt),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      OutlinedButton(
                                        onPressed: () {},
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(color: Theme.of(context).primaryColor),
                                        ),
                                        child: Text('Learn More', style: TextStyle(color: Theme.of(context).primaryColor)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Material(
                                elevation: 4,
                                borderRadius: BorderRadius.circular(18),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?auto=format&fit=crop&w=600&h=500&q=80",
                                    height: 250,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
                // Features Section
                Container(
                  color: isDark ? Color(0xFF222032) : Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 32,  horizontal: 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Everything You Need For Your Fitness Goals',
                        style: TextStyle(
                          fontSize: isPhone ? 20 : 26,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: isPhone ? 16 : 24),
                      Wrap(
                        spacing: 12,
                        runSpacing: 14,
                        alignment: WrapAlignment.center,
                        children: [
                          _FeatureTile(
                            icon: Icons.chat,
                            title: 'AI Fitness Coach',
                            desc: 'Personalized advice, workout tips, and motivation from your AI fitness coach.',
                            compact: isPhone,
                          ),
                          _FeatureTile(
                            icon: Icons.restaurant,
                            title: 'Food Tracking',
                            desc: 'Track calories by taking photos or entering your meals.',
                            compact: isPhone,
                          ),
                          _FeatureTile(
                            icon: Icons.fitness_center,
                            title: 'Workout Tracking',
                            desc: 'Log workouts,burned calories and metrics{VO2max,Heart rate,Duration,etc}',
                            compact: isPhone,
                          ),
                          _FeatureTile(
                            icon: Icons.bar_chart,
                            title: 'Diet Recommendations',
                            desc: 'Personalized diet plans with images and nutritional info for your needs.',
                            compact: isPhone,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // CTA Section
                Padding(
                  padding: EdgeInsets.symmetric(vertical: isPhone ? 28 : 44, horizontal: 9),
                  child: Column(
                    children: [
                      Text(
                        'Ready to Transform Your Fitness Journey?',
                        style: TextStyle(
                          fontSize: isPhone ? 20 : 26,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: isPhone ? 10 : 12),
                      Text(
                        'Join thousands of users achieving their fitness goals with FitPro.',
                        style: TextStyle(fontSize: isPhone ? 16 : 18, color: Colors.grey[700]),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: isPhone ? 16 : 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            textStyle: TextStyle(fontSize: isPhone ? 17 : 18),
                          ),
                          child: Text('Start Your Free Trial'),
                        ),
                      ),
                    ],
                  ),
                ),
                // Footer
                Container(
                  color: isDark ? Color(0xFF111111) : Colors.grey[100],
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 9),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.fitness_center, color: Theme.of(context).primaryColor, size: 20),
                          SizedBox(width: 8),
                          Text('FitPro', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                          Spacer(),
                          _FooterLink('Privacy'),
                          _FooterLink('Terms'),
                          _FooterLink('Contact'),
                          _FooterLink('About'),
                        ],
                      ),
                      SizedBox(height: 10),
                      Center(
                        child: Text('© 2025 FitPro. All rights reserved.', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// class LandingPage extends StatelessWidget {
//   final bool isAuthenticated;
  
//   const LandingPage({Key? key, required this.isAuthenticated}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final screenWidth = MediaQuery.of(context).size.width;
//     final isPhone = screenWidth < 600;

//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: isPhone ? 10.0 : 24.0, vertical: 8.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 // Header
//                 Padding(
//                   padding: EdgeInsets.symmetric(vertical: 12),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Icon(Icons.fitness_center, color: Theme.of(context).primaryColor, size: 28),
//                           SizedBox(width: 8),  
//                           Text(
//                             'FitPro',
//                             style: TextStyle(
//                               color: Theme.of(context).primaryColor,
//                               fontSize: isPhone ? 30 : 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           Spacer(),
//                           // Auth buttons in header (for desktop)
//                           if (!isPhone && !isAuthenticated) ...[
//                             OutlinedButton(
//                               onPressed: () => _showAuthModal(context, isSignUp: false),
//                               style: OutlinedButton.styleFrom(
//                                 side: BorderSide(color: Theme.of(context).primaryColor),
//                               ),
//                               child: Text('Login', style: TextStyle(color: Theme.of(context).primaryColor)),
//                             ),
//                             SizedBox(width: 8),
//                             ElevatedButton(
//                               onPressed: () => _showAuthModal(context, isSignUp: true),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Theme.of(context).primaryColor),
//                               child: Text('Sign Up'),
//                             ),
//                           ] else if (!isPhone && isAuthenticated) ...[
//                             PopupMenuButton(
//                               child: CircleAvatar(
//                                 backgroundColor: Theme.of(context).primaryColor,
//                                 child: Icon(Icons.person, color: Colors.white),
//                               ),
//                               itemBuilder: (context) => [
//                                 PopupMenuItem(
//                                   child: Text('Profile'),
//                                   onTap: () {},
//                                 ),
//                                 PopupMenuItem(
//                                   child: Text('Settings'),
//                                   onTap: () {},
//                                 ),
//                                 PopupMenuItem(
//                                   child: Text('Logout'),
//                                   onTap: () async {
//                                     try {
//                                       await ClerkAuth.of(context).signOut();
//                                     } catch (e) {
//                                       print('Sign out error: $e');
//                                     }
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ],
//                       ),
//                       SizedBox(height: 10),
//                       // Navigation - only show if authenticated
//                       if (isAuthenticated)
//                         SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: Row(
//                             children: [
//                               _NavButton(text: 'Nutrition', onPressed: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context) => const NutritionPage()));
//                               }),
//                               _NavButton(text: 'AI Coach', onPressed: () {
//                                 Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatPage()));
//                               }),
//                               _NavButton(text: 'Workouts', onPressed: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context) => const WorkoutPage()));
//                               }),
//                               _NavButton(text: 'Diet Plans', onPressed: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context) => const DietPage()));
//                               }),
//                               _NavButton(text: 'Dashboard', onPressed: (){
//                                 // TODO: Implement dashboard
//                               }),
//                             ],
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
                
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 9),
//                   child: isPhone
//                       ? Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // SizedBox(height: 10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           if (!isAuthenticated) ...[
//                             OutlinedButton(
//                               onPressed: () => _showAuthModal(context, isSignUp: false),
//                               style: OutlinedButton.styleFrom(
//                                 side: BorderSide(color: Theme.of(context).primaryColor),
//                               ),
//                               child: Text('Login', style: TextStyle(color: Theme.of(context).primaryColor)),
//                             ),
//                             SizedBox(width: 8),
//                             ElevatedButton(
//                               onPressed: () => _showAuthModal(context, isSignUp: true),
//                               style: ElevatedButton.styleFrom(
//                                   backgroundColor: Theme.of(context).primaryColor),
//                               child: Text('Sign Up'),
//                             ),
//                           ] else ...[
//                             PopupMenuButton(
//                               child: CircleAvatar(
//                                 backgroundColor: Theme.of(context).primaryColor,
//                                 child: Icon(Icons.person, color: Colors.white),
//                               ),
//                               itemBuilder: (context) => [
//                                 PopupMenuItem(
//                                   child: Text('Profile'),
//                                   onTap: () {},
//                                 ),
//                                 PopupMenuItem(
//                                   child: Text('Settings'),
//                                   onTap: () {},
//                                 ),
//                                 PopupMenuItem(
//                                   child: Text('Logout'),
//                                   onTap: () async {
//                                     try {
//                                       await ClerkAuth.of(context).signOut();
//                                     } catch (e) {
//                                       print('Sign out error: $e');
//                                     }
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ],
//                       ),
//                       // Divider(),
//                 // Hero Section
//                             Text.rich(
//                               TextSpan(
//                                 text: 'Your Personal ',
//                                 children: [
//                                   TextSpan(
//                                       text: 'Fitness Journey',
//                                       style: TextStyle(color: Theme.of(context).primaryColor)),
//                                   TextSpan(text: ' Starts Here'),
//                                 ],
//                               ),
//                               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                             ),
//                             SizedBox(height: 12),
//                             Text(
//                               'Track calories, monitor workouts, get AI-powered diet recommendations, and chat with your virtual fitness coach.',
//                               style: TextStyle(fontSize: 16, color: Colors.grey[700]),
//                             ),
//                             SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 ElevatedButton(
//                                   onPressed: () {
//                                     if (isAuthenticated) {
//                                       // Navigate to dashboard or main feature
//                                       Navigator.push(context, MaterialPageRoute(builder: (context) => const NutritionPage()));
//                                     } else {
//                                       _showAuthModal(context, isSignUp: true);
//                                     }
//                                   },
//                                   style: ElevatedButton.styleFrom(
//                                       backgroundColor: Theme.of(context).primaryColor),
//                                   child: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Text(isAuthenticated ? 'Dashboard' : 'Get Started'),
//                                       Icon(Icons.arrow_right_alt),
//                                     ],
//                                   ),
//                                 ),
//                                 SizedBox(width: 8),
//                                 OutlinedButton(
//                                   onPressed: () {},
//                                   style: OutlinedButton.styleFrom(
//                                     side: BorderSide(color: Theme.of(context).primaryColor),
//                                   ),
//                                   child: Text('Learn More', style: TextStyle(color: Theme.of(context).primaryColor)),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 16),
//                             Material(
//                               elevation: 2,
//                               borderRadius: BorderRadius.circular(12),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(12),
//                                 child: Image.network(
//                                   "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?auto=format&fit=crop&w=600&h=500&q=80",
//                                   height: 190,
//                                   width: double.infinity,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         )
//                       : Row(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text.rich(
//                                     TextSpan(
//                                       text: 'Your Personal ',
//                                       children: [
//                                         TextSpan(
//                                             text: 'Fitness Journey',
//                                             style: TextStyle(color: Theme.of(context).primaryColor)),
//                                         TextSpan(text: ' Starts Here'),
//                                       ],
//                                     ),
//                                     style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
//                                   ),
//                                   SizedBox(height: 18),
//                                   Text(
//                                     'Track calories, monitor workouts, get AI-powered diet recommendations, and chat with your virtual fitness coach.',
//                                     style: TextStyle(fontSize: 18, color: Colors.grey[700]),
//                                   ),
//                                   SizedBox(height: 20),
//                                   Row(
//                                     children: [
//                                       ElevatedButton(
//                                         onPressed: () {
//                                           if (isAuthenticated) {
//                                             // Navigate to dashboard or main feature
//                                             Navigator.push(context, MaterialPageRoute(builder: (context) => const NutritionPage()));
//                                           } else {
//                                             _showAuthModal(context, isSignUp: true);
//                                           }
//                                         },
//                                         style: ElevatedButton.styleFrom(
//                                             backgroundColor: Theme.of(context).primaryColor),
//                                         child: Row(
//                                           mainAxisSize: MainAxisSize.min,
//                                           children: [
//                                             Text(isAuthenticated ? 'Dashboard' : 'Get Started'),
//                                             Icon(Icons.arrow_right_alt),
//                                           ],
//                                         ),
//                                       ),
//                                       SizedBox(width: 12),
//                                       OutlinedButton(
//                                         onPressed: () {},
//                                         style: OutlinedButton.styleFrom(
//                                           side: BorderSide(color: Theme.of(context).primaryColor),
//                                         ),
//                                         child: Text('Learn More', style: TextStyle(color: Theme.of(context).primaryColor)),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             SizedBox(width: 16),
//                             Expanded(
//                               child: Material(
//                                 elevation: 4,
//                                 borderRadius: BorderRadius.circular(18),
//                                 child: ClipRRect(
//                                   borderRadius: BorderRadius.circular(12),
//                                   child: Image.network(
//                                     "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?auto=format&fit=crop&w=600&h=500&q=80",
//                                     height: 250,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                 ),
                
//                 // Features Section
//                 Container(
//                   color: isDark ? Color(0xFF222032) : Colors.white,
//                   padding: EdgeInsets.symmetric(vertical: 32, horizontal: 9),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       Text(
//                         'Everything You Need For Your Fitness Goals',
//                         style: TextStyle(
//                           fontSize: isPhone ? 20 : 26,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       SizedBox(height: isPhone ? 16 : 24),
//                       Wrap(
//                         spacing: 12,
//                         runSpacing: 14,
//                         alignment: WrapAlignment.center,
//                         children: [
//                           _FeatureTile(
//                             icon: Icons.chat,
//                             title: 'AI Fitness Coach',
//                             desc: 'Personalized advice, workout tips, and motivation from your AI fitness coach.',
//                             compact: isPhone,
//                           ),
//                           _FeatureTile(
//                             icon: Icons.restaurant,
//                             title: 'Food Tracking',
//                             desc: 'Track calories by taking photos or entering your meals.',
//                             compact: isPhone,
//                           ),
//                           _FeatureTile(
//                             icon: Icons.fitness_center,
//                             title: 'Workout Tracking',
//                             desc: 'Log workouts,burned calories and metrics{VO2max,Heart rate,Duration,etc}',
//                             compact: isPhone,
//                           ),
//                           _FeatureTile(
//                             icon: Icons.bar_chart,
//                             title: 'Diet Recommendations',
//                             desc: 'Personalized diet plans with images and nutritional info for your needs.',
//                             compact: isPhone,
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
                
//                 // CTA Section
//                 Padding(
//                   padding: EdgeInsets.symmetric(vertical: isPhone ? 28 : 44, horizontal: 9),
//                   child: Column(
//                     children: [
//                       Text(
//                         isAuthenticated 
//                           ? 'Ready to Continue Your Journey?' 
//                           : 'Ready to Transform Your Fitness Journey?',
//                         style: TextStyle(
//                           fontSize: isPhone ? 20 : 26,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       SizedBox(height: isPhone ? 10 : 12),
//                       Text(
//                         isAuthenticated
//                           ? 'Continue tracking your progress and achieving your fitness goals.'
//                           : 'Join thousands of users achieving their fitness goals with FitPro.',
//                         style: TextStyle(fontSize: isPhone ? 16 : 18, color: Colors.grey[700]),
//                         textAlign: TextAlign.center,
//                       ),
//                       SizedBox(height: isPhone ? 16 : 24),
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: () {
//                             if (isAuthenticated) {
//                               // Navigate to main app features
//                               Navigator.push(context, MaterialPageRoute(builder: (context) => const NutritionPage()));
//                             } else {
//                               _showAuthModal(context, isSignUp: true);
//                             }
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Theme.of(context).primaryColor,
//                             padding: EdgeInsets.symmetric(vertical: 16),
//                             textStyle: TextStyle(fontSize: isPhone ? 17 : 18),
//                           ),
//                           child: Text(isAuthenticated ? 'Go to Dashboard' : 'Start Your Free Trial'),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
                
//                 // Footer
//                 Container(
//                   color: isDark ? Color(0xFF111111) : Colors.grey[100],
//                   padding: EdgeInsets.symmetric(vertical: 20, horizontal: 9),
//                   child: Column(
//                     children: [
//                       Row(
//                         children: [
//                           Icon(Icons.fitness_center, color: Theme.of(context).primaryColor, size: 20),
//                           SizedBox(width: 8),
//                           Text('FitPro', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
//                           Spacer(),
//                           _FooterLink('Privacy'),
//                           _FooterLink('Terms'),
//                           _FooterLink('Contact'),
//                           _FooterLink('About'),
//                         ],
//                       ),
//                       SizedBox(height: 10),
//                       Center(
//                         child: Text('© 2025 FitPro. All rights reserved.', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _showAuthModal(BuildContext context, {required bool isSignUp}) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => Container(
//         height: MediaQuery.of(context).size.height * 0.9,
//         decoration: BoxDecoration(
//           color: Theme.of(context).scaffoldBackgroundColor,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: ClerkAuthentication(
//           // You can customize the authentication UI here
//           // For example, set initial mode to sign up or sign in
//         ),
//       ),
//     );
//   }
// }



// Feature Card
class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title, desc;
  final bool compact;
  const _FeatureTile({required this.icon, required this.title, required this.desc, this.compact = false});
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: compact ? 155 : 230,
      padding: EdgeInsets.all(compact ? 12 : 18,),
      margin: EdgeInsets.symmetric(vertical: compact ? 6 : 10),
      decoration: BoxDecoration(
        color: isDark ? Color(0xFF222032) : Colors.green[50],
        borderRadius: BorderRadius.circular(16),
        boxShadow: [if (!isDark) BoxShadow(blurRadius: 4, color: Colors.black12)],
      ),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: const Color.fromARGB(255, 0, 183, 6),
            child: Icon(icon, color: Colors.green, size: compact ? 22 : 28),
            radius: compact ? 20 : 28,
          ),
          SizedBox(height: compact ? 8 : 12),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: compact ? 13 : 16),
              textAlign: TextAlign.center),
          SizedBox(height: compact ? 6 : 8),
          Text(desc, style: TextStyle(color: Colors.grey[700], fontSize: compact ? 12 : 14),
              textAlign: TextAlign.center, maxLines: compact ? 3 : 4, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

// Footer link
Widget _FooterLink(String text) => TextButton(
    onPressed: () {},
    child: Text(text, style: TextStyle(color: Colors.green, fontSize: 13)));
