/// Model for tracking user progress
class UserProgress {
  final String userId;
  int totalXp;
  int currentStreak;
  int longestStreak;
  DateTime? lastActivityDate;
  Map<String, int> completedLessons; // lessonId -> xp earned
  List<String> unlockedModuleIds; // list of unlocked module IDs
  List<String> achievements;
  int level;
  
  UserProgress({
    required this.userId,
    this.totalXp = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastActivityDate,
    Map<String, int>? completedLessons,
    List<String>? unlockedModuleIds,
    List<String>? achievements,
    this.level = 1,
  }) : completedLessons = completedLessons ?? {},
       unlockedModuleIds = unlockedModuleIds ?? [],
       achievements = achievements ?? [];
  
  // XP required for the next level
  int get xpForNextLevel => level * 100;
  
  // XP gained in the current level
  int get xpInCurrentLevel => totalXp - ((level - 1) * 100);
  
  bool isLessonCompleted(String lessonId) => completedLessons.containsKey(lessonId);
  
  bool isModuleUnlocked(String moduleId) => unlockedModuleIds.contains(moduleId);
  
  void completeLesson(String lessonId, int xp) {
    if (!isLessonCompleted(lessonId)) {
      completedLessons[lessonId] = xp;
      totalXp += xp;
      _updateLevel();
      _updateStreak();
    }
  }
  
  void unlockModule(String moduleId) {
    if (!unlockedModuleIds.contains(moduleId)) {
      unlockedModuleIds.add(moduleId);
    }
  }
  
  void addAchievement(String achievementId) {
    if (!achievements.contains(achievementId)) {
      achievements.add(achievementId);
    }
  }
  
  void _updateLevel() {
    // Level up every 100 XP
    level = (totalXp / 100).floor() + 1;
  }
  
  void _updateStreak() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    if (lastActivityDate == null) {
      currentStreak = 1;
      lastActivityDate = today;
    } else {
      final lastActivity = DateTime(
        lastActivityDate!.year,
        lastActivityDate!.month,
        lastActivityDate!.day,
      );
      
      final daysDifference = today.difference(lastActivity).inDays;
      
      if (daysDifference == 0) {
        // Same day, no change
        return;
      } else if (daysDifference == 1) {
        // Next day, continue streak
        currentStreak++;
        if (currentStreak > longestStreak) {
          longestStreak = currentStreak;
        }
      } else {
        // Streak broken
        currentStreak = 1;
      }
      
      lastActivityDate = today;
    }
  }
  
  Map<String, dynamic> toJson() => {
    'userId': userId,
    'totalXp': totalXp,
    'currentStreak': currentStreak,
    'longestStreak': longestStreak,
    'lastActivityDate': lastActivityDate?.toIso8601String(),
    'completedLessons': completedLessons,
    'unlockedModuleIds': unlockedModuleIds,
    'achievements': achievements,
    'level': level,
  };
  
  factory UserProgress.fromJson(Map<String, dynamic> json) => UserProgress(
    userId: json['userId'],
    totalXp: json['totalXp'] ?? 0,
    currentStreak: json['currentStreak'] ?? 0,
    longestStreak: json['longestStreak'] ?? 0,
    lastActivityDate: json['lastActivityDate'] != null 
        ? DateTime.parse(json['lastActivityDate']) 
        : null,
    completedLessons: Map<String, int>.from(json['completedLessons'] ?? {}),
    unlockedModuleIds: List<String>.from(json['unlockedModuleIds'] ?? []),
    achievements: List<String>.from(json['achievements'] ?? []),
    level: json['level'] ?? 1,
  );
}
