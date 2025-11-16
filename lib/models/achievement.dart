/// Model for achievements/badges
class Achievement {
  final String id;
  final String title;
  final String description;
  final String icon;
  final AchievementType type;
  final int targetValue;
  
  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.type,
    required this.targetValue,
  });
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'icon': icon,
    'type': type.toString(),
    'targetValue': targetValue,
  };
  
  factory Achievement.fromJson(Map<String, dynamic> json) => Achievement(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    icon: json['icon'],
    type: AchievementType.values.firstWhere((t) => t.toString() == json['type']),
    targetValue: json['targetValue'],
  );
}

enum AchievementType {
  lessonsCompleted,
  streakDays,
  xpEarned,
  perfectScore,
  moduleCompleted
}
