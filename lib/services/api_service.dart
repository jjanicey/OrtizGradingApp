import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Replace this with the actual URL provided by your teacher
  static const String _baseUrl = "https://teacher-api-link.com/api";
  static const String _apiKey = "YOUR_1_1_API_KEY_HERE";

  Future<void> uploadGradeToTeacher(String studentId, double grade) async {
    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/submit-grade"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $_apiKey", // This is where the 1:1 key goes
        },
        body: jsonEncode({
          "student_id": studentId,
          "grade": grade,
          "timestamp": DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 200) {
        print("Grade successfully synced with Teacher's system.");
      } else {
        print("Failed to sync: ${response.body}");
      }
    } catch (e) {
      print("Connection error: $e");
    }
  }
}