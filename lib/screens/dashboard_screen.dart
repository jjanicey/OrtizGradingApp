import 'package:flutter/material.dart';
import 'package:Ortiz/screens/records_screen.dart';
import 'package:Ortiz/screens/todo_screen.dart';
import 'package:Ortiz/screens/profile_screen.dart';
import 'package:Ortiz/screens/about_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Premium Ortiz Palette
    const charcoalDark = Color(0xFF222831);
    const softGold = Color(0xFFD4AF37);
    const offWhite = Color(0xFFF5F5F5);

    return Scaffold(
      backgroundColor: offWhite,
      body: Column(
        children: [
          // 1. CUSTOM GRADIENT HEADER
          Container(
            padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 30),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [charcoalDark, Color(0xFF393E46)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "WELCOME BACK,",
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 10,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "JANICE JOY",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProfileScreen()),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: softGold, width: 2),
                        ),
                        child: const CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.white10,
                          child: Icon(Icons.person, color: Colors.white, size: 24),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 2. WORKSPACE CONTENT
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              children: [
                const Text(
                  "WORKSPACE",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.5,
                    color: Colors.black26,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Grades Tile
                _buildModernActionTile(
                  context,
                  "ACADEMIC RECORDS",
                  "View your current grades",
                  Icons.auto_stories_outlined,
                  () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RecordsScreen())),
                ),

                // To-Do Tile
                _buildModernActionTile(
                  context,
                  "TASK MANAGER",
                  "Manage your daily todos",
                  Icons.assignment_turned_in_outlined,
                  () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TodoScreen())),
                ),

                // About Tile
                _buildModernActionTile(
                  context,
                  "ABOUT DEVELOPER",
                  "Personal information & bio",
                  Icons.badge_outlined,
                  () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutScreen())),
                ),

                const SizedBox(height: 30),
                const Center(
                  child: Text(
                    "ORTIZ GRADING APP • 2026",
                    style: TextStyle(
                      color: Colors.black12,
                      fontSize: 10,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Modern horizontal list-style tiles for better UX
  Widget _buildModernActionTile(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFD4AF37).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: const Color(0xFFD4AF37), size: 28),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF222831),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.black38,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, color: Colors.black12, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}