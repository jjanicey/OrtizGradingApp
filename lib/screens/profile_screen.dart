import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:Ortiz/screens/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Premium Ortiz Palette
  static const charcoalDark = Color(0xFF222831); 
  static const softGold = Color(0xFFD4AF37);  
  static const offWhite = Color(0xFFF5F5F5);

  bool _isLoading = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadProfileData() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        DocumentSnapshot doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUser.uid)
            .get();

        if (doc.exists && doc.data() != null && mounted) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          _nameController.text = data['name'] ?? '';
          _usernameController.text = data['username'] ?? '';
          _emailController.text = data['email'] ?? '';
        } else if (mounted) {
          _emailController.text = currentUser.email ?? '';
        }
      }
    } catch (e) {
      debugPrint("Error loading profile: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _saveProfileToCloud() async {
    setState(() => _isLoading = true);
    try {
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUser.uid)
            .set({
          'name': _nameController.text.trim(),
          'username': _usernameController.text.trim(),
          'email': _emailController.text.trim(),
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("PROFILE SAVED SUCCESSFULLY", 
                style: TextStyle(letterSpacing: 1.0, color: softGold, fontWeight: FontWeight.bold)),
            backgroundColor: charcoalDark,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.toString()}"), backgroundColor: Colors.redAccent),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: offWhite,
      extendBodyBehindAppBar: true, // Seamless integration with top banner
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text(
          "PROFILE", 
          style: TextStyle(fontWeight: FontWeight.w400, letterSpacing: 6.0, color: Colors.white, fontSize: 16)
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.power_settings_new_outlined, color: Colors.white),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (!mounted) return;
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()), (route) => false);
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator(color: softGold))
          : Column(
              children: [
                // 1. TOP HERO GRADIENT BANNER
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [charcoalDark, Color(0xFF393E46)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(45),
                          bottomRight: Radius.circular(45),
                        ),
                      ),
                    ),
                    // Overlapping Avatar Frame
                    Positioned(
                      bottom: -45,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: offWhite, width: 4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.person_outline, size: 45, color: charcoalDark),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 65),

                // 2. INPUT FORMS CONTAINER
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 28.0),
                    children: [
                      const Text(
                        "ACCOUNT ACCREDITATION",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2.0,
                          color: Colors.black26,
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      _buildModernProfileField("Full Name", _nameController, Icons.badge_outlined),
                      _buildModernProfileField("Username", _usernameController, Icons.fingerprint_rounded),
                      _buildModernProfileField("Email Address", _emailController, Icons.mail_outline_rounded),
                    ],
                  ),
                ),
              ],
            ),
      floatingActionButton: _isLoading ? null : FloatingActionButton.extended(
        backgroundColor: charcoalDark,
        foregroundColor: softGold,
        onPressed: _saveProfileToCloud,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        icon: const Icon(Icons.save_outlined),
        label: const Text("SAVE PROFILE", style: TextStyle(letterSpacing: 1.5, fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }

  // Unified Card-based entry system matching the Login screen layout
  Widget _buildModernProfileField(String label, TextEditingController controller, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black.withOpacity(0.015)),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: charcoalDark, fontSize: 15, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          icon: Icon(icon, color: softGold, size: 20),
          border: InputBorder.none,
          labelText: label.toUpperCase(),
          labelStyle: const TextStyle(
            color: Colors.black26,
            fontSize: 10,
            letterSpacing: 1.5,
            fontWeight: FontWeight.bold,
          ),
          floatingLabelStyle: const TextStyle(
            color: softGold,
            letterSpacing: 1.5,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}