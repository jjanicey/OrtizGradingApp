import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Premium Ortiz Palette
    const charcoalDark = Color(0xFF222831);
    const softGold = Color(0xFFD4AF37);
    const deepGold = Color(0xFFB8860B);
    const offWhite = Color(0xFFF5F5F5);

    return Scaffold(
      backgroundColor: offWhite,
      extendBodyBehindAppBar: true, // Allows content to sit under the status bar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
      ),
      body: Column(
        children: [
          // 1. TOP GRADIENT SECTION
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                height: 220,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [charcoalDark, Color(0xFF393E46)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "ORTIZ GRADING APP",
                      style: TextStyle(
                        color: softGold,
                        letterSpacing: 4,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 40),
                  ],
                ),
              ),
              // Floating Profile Image
              Positioned(
                bottom: -50,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: offWhite, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 55, color: charcoalDark),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 65),

          // 2. IDENTITY SECTION
          const Text(
            "JANICE JOY ORTIZ",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: charcoalDark,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: softGold.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "IT STUDENT",
              style: TextStyle(
                fontSize: 10,
                color: deepGold,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.0,
              ),
            ),
          ),

          const SizedBox(height: 30),

          // 3. INFORMATION GRID
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildModernTile(Icons.school_rounded, "COURSE", "BS in Information Technology"),
                _buildModernTile(Icons.groups_rounded, "YEAR & SECTION", "3rd Year - Section A"),
                _buildModernTile(Icons.alternate_email_rounded, "EMAIL", "janiceortiz@gmail.com"),
                _buildModernTile(Icons.phone_android_rounded, "CONTACT", "+63 970 698 1235"),
                _buildModernTile(Icons.push_pin_rounded, "LOCATION", "Lupon, Davao Oriental"),
                
                const SizedBox(height: 20),
                
                const Center(
                  child: Text(
                    "Ortiz Grading App • Version 1.0.0",
                    style: TextStyle(color: Colors.black26, fontSize: 10, letterSpacing: 1),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernTile(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black.withOpacity(0.03)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF9F9F9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFFD4AF37), size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.black26,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF222831),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}