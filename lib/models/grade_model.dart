import 'package:flutter/material.dart';

class GradeCategory {
  final String category;
  final String type;
  final List<dynamic> data;

  GradeCategory({required this.category, required this.type, required this.data});

  // Maps the JSON data to our class
  factory GradeCategory.fromJson(Map<String, dynamic> json) {
    return GradeCategory(
      category: json['category'],
      type: json['type'],
      data: json['data'],
    );
  }

  // Returns the icon based on the category name
  IconData get icon {
    switch (category.toLowerCase()) {
      case 'attendance': return Icons.people_outline;
      case 'quizzes': return Icons.quiz_outlined;
      case 'activity': return Icons.assignment_outlined;
      case 'oral recitation': return Icons.record_voice_over_outlined;
      case 'exam': return Icons.description_outlined;
      default: return Icons.star_border;
    }
  }
}