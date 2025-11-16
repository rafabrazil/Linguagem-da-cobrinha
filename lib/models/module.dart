import 'package:pylearn/providers/app_provider.dart';

/// Model for a learning module (e.g., Basics, Intermediate, Advanced)
class Module {
  final String id;
  final String title;
  final String description;
  final String icon;
  final int orderIndex;
  final ModuleDifficulty difficulty;
  final List<String> lessonIds;
  final int totalXp;
  final AvailableCourse course;

  Module({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.orderIndex,
    required this.difficulty,
    required this.lessonIds,
    required this.totalXp,
    required this.course,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'icon': icon,
        'orderIndex': orderIndex,
        'difficulty': difficulty.toString(),
        'lessonIds': lessonIds,
        'totalXp': totalXp,
        'course': course.toString(),
      };

  factory Module.fromJson(Map<String, dynamic> json) {
    return Module(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      icon: json['icon'],
      orderIndex: json['orderIndex'],
      difficulty: ModuleDifficulty.values.firstWhere(
        (d) => d.toString() == json['difficulty'],
        orElse: () => ModuleDifficulty.beginner,
      ),
      lessonIds: List<String>.from(json['lessonIds'] ?? []),
      totalXp: json['totalXp'],
      course: AvailableCourse.values.firstWhere(
        (c) => c.toString() == json['course'],
        orElse: () => AvailableCourse.python, // Default course if not found
      ),
    );
  }
}

enum ModuleDifficulty {
  beginner,
  intermediate,
  advanced,
  expert,
}
