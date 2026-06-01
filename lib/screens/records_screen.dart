import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:Ortiz/models/grade_model.dart';

class RecordsScreen extends StatefulWidget {
  const RecordsScreen({super.key});

  @override
  State<RecordsScreen> createState() => _RecordsScreenState();
}

class _RecordsScreenState extends State<RecordsScreen> {
  // Ortiz Premium Palette
  static const charcoalDark = Color(0xFF222831);
  static const softGold = Color(0xFFD4AF37);
  static const offWhite = Color(0xFFF5F5F5);

  late Future<List<GradeCategory>> _gradeRecordsFuture;

  @override
  void initState() {
    super.initState();
    _gradeRecordsFuture = fetchGrades();
  }

  Future<List<GradeCategory>> fetchGrades() async {
    const String apiUrl = "https://teacher-portal.com/api/my-grades";
    const String apiKey = "YOUR_1_1_API_KEY";

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          "Authorization": "Bearer $apiKey",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> jsonResponse = jsonDecode(response.body);
        return jsonResponse.map((data) => GradeCategory.fromJson(data)).toList();
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Connection Error: Check your internet");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: offWhite,
      extendBodyBehindAppBar: true, // Allows the gradient to flow under the status bar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text(
          "ACADEMIC RECORDS",
          style: TextStyle(
            fontWeight: FontWeight.w400, 
            letterSpacing: 4.0, 
            color: Colors.white, 
            fontSize: 14
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 1. TOP HERO SECTION
          Container(
            height: 180,
            width: double.infinity,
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
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 40),
                Text(
                  "LATEST PERFORMANCE",
                  style: TextStyle(
                    color: Colors.white30,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  ),
                ),
              ],
            ),
          ),

          // 2. DYNAMIC LIST CONTENT
          Expanded(
            child: FutureBuilder<List<GradeCategory>>(
              future: _gradeRecordsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: softGold));
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      "Error: ${snapshot.error}", 
                      style: const TextStyle(color: Colors.redAccent, fontSize: 12)
                    )
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("No records found in the database."));
                }

                final records = snapshot.data!;

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                  itemCount: records.length,
                  itemBuilder: (context, index) {
                    final record = records[index];
                    return _buildModernExpansionCard(record);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernExpansionCard(GradeCategory record) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03), 
            blurRadius: 10, 
            offset: const Offset(0, 4)
          )
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: softGold,
          collapsedIconColor: Colors.black26,
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: offWhite,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(record.icon, color: softGold, size: 20),
          ),
          title: Text(
            record.category.toUpperCase(),
            style: const TextStyle(
              color: charcoalDark, 
              fontSize: 12, 
              fontWeight: FontWeight.bold, 
              letterSpacing: 1.5
            ),
          ),
          children: record.data.map((item) => _buildModernDataRow(item, record.type)).toList(),
        ),
      ),
    );
  }

  Widget _buildModernDataRow(dynamic item, String type) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFF1F1F1), width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (type == 'attendance') ...[
            Text(
              item['date'], 
              style: const TextStyle(color: charcoalDark, fontSize: 13, fontWeight: FontWeight.w500)
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: (item['status'] == 'Present' ? Colors.green : Colors.orange).withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                item['status'].toUpperCase(),
                style: TextStyle(
                  color: item['status'] == 'Present' ? Colors.green : Colors.orange,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ] else ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'], 
                  style: const TextStyle(color: charcoalDark, fontWeight: FontWeight.bold, fontSize: 13)
                ),
                const SizedBox(height: 2),
                Text(
                  item['date'], 
                  style: const TextStyle(color: Colors.black26, fontSize: 10, fontWeight: FontWeight.bold)
                ),
              ],
            ),
            Text(
              "${item['score']}/${item['total']}",
              style: const TextStyle(
                color: softGold, 
                fontWeight: FontWeight.w900, 
                fontSize: 14,
                letterSpacing: 1
              ),
            ),
          ],
        ],
      ),
    );
  }
}