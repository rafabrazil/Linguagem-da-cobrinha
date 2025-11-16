import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/achievement.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conquistas'),
      ),
      body: SafeArea(
        child: Consumer<AppProvider>(
          builder: (context, provider, child) {
            final unlockedIds = provider.userProgress?.achievements ?? [];
            final achievements = provider.achievements;
            
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: achievements.length,
              itemBuilder: (context, index) {
                final achievement = achievements[index];
                final isUnlocked = unlockedIds.contains(achievement.id);
                
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: AchievementCard(
                    achievement: achievement,
                    isUnlocked: isUnlocked,
                    currentProgress: _getCurrentProgress(
                      achievement,
                      provider,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  int _getCurrentProgress(Achievement achievement, AppProvider provider) {
    final userProgress = provider.userProgress;
    if (userProgress == null) return 0;
    
    switch (achievement.type) {
      case AchievementType.lessonsCompleted:
        return userProgress.completedLessons.length;
      case AchievementType.streakDays:
        return userProgress.currentStreak;
      case AchievementType.xpEarned:
        return userProgress.totalXp;
      case AchievementType.moduleCompleted:
        int completedModules = 0;
        for (var module in provider.modules) {
          final moduleLessons = provider.getLessonsForModule(module.id);
          if (moduleLessons.every((l) => userProgress.isLessonCompleted(l.id))) {
            completedModules++;
          }
        }
        return completedModules;
      default:
        return 0;
    }
  }
}

class AchievementCard extends StatelessWidget {
  final Achievement achievement;
  final bool isUnlocked;
  final int currentProgress;

  const AchievementCard({
    super.key,
    required this.achievement,
    required this.isUnlocked,
    required this.currentProgress,
  });

  @override
  Widget build(BuildContext context) {
    final progressPercent = (currentProgress / achievement.targetValue).clamp(0.0, 1.0);
    
    return Card(
      elevation: isUnlocked ? 4 : 1,
      child: Container(
        decoration: isUnlocked
            ? BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primaryContainer,
                    Theme.of(context).colorScheme.secondaryContainer,
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              )
            : null,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: isUnlocked
                      ? Colors.white
                      : Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    achievement.icon,
                    style: TextStyle(
                      fontSize: 32,
                      color: isUnlocked ? null : Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      achievement.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isUnlocked ? null : Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      achievement.description,
                      style: TextStyle(
                        fontSize: 12,
                        color: isUnlocked ? Colors.grey[700] : Colors.grey[400],
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (!isUnlocked) ...[
                      LinearProgressIndicator(
                        value: progressPercent,
                        backgroundColor: Colors.grey[200],
                        minHeight: 6,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$currentProgress / ${achievement.targetValue}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[600],
                        ),
                      ),
                    ] else
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Conquistado! ✓',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
