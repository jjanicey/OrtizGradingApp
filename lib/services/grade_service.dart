import 'dart:convert';
import 'dart:async'; // For TimeoutException
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import '../models/grade_model.dart';

class GradeService {
  static const String _baseUrl = "https://teacher-api-system.com/api";
  static const String _apiKey = "YOUR_1_1_API_KEY_HERE";

  Future<List<GradeCategory>> fetchGradesFromApi() async {
    try {
      final String? uid = FirebaseAuth.instance.currentUser?.uid;
      
      final response = await http.get(
        Uri.parse("$_baseUrl/grades?uid=$uid"), 
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $_apiKey",
        },
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((item) => GradeCategory.fromJson(item)).toList();
      } else if (response.statusCode == 401) {
        throw "Unauthorized: Invalid API Key.";
      } else {
        throw "Server returned error: ${response.statusCode}";
      }
    } on TimeoutException {
      throw "Connection timed out. Please check your internet.";
    } catch (e) {
      throw "Error: $e";
    }
  }
}