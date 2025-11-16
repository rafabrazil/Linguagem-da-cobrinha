import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/module.dart';
import '../models/lesson.dart';
import 'exercise_screen.dart';
import 'logic_quiz_config_screen.dart';
import 'logic_map_screen.dart'; // Import the new map screen

class LessonsScreen extends StatelessWidget {
  final Module module;

  const LessonsScreen({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    final lessons = context.read<AppProvider>().getLessonsForModule(module.id);
    final isLogicModule = lessons.any((lesson) => lesson.type == LessonType.logicQuiz);

    return Scaffold(
      appBar: AppBar(
        title: Text(module.title),
        actions: [
          if (isLogicModule)
            IconButton(
              icon: const Icon(Icons.map_outlined),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LogicMapScreen()),
                );
              },
              tooltip: 'Ver Mapa de Progresso',
            ),
        ],
      ),
      body: SafeArea(
        child: Consumer<AppProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                if (isLogicModule)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.quiz),
                      label: const Text('Iniciar Quiz Personalizado'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LogicQuizConfigScreen(lessons: lessons),
                          ),
                        );
                      },
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: lessons.length,
                    itemBuilder: (context, index) {
                      final lesson = lessons[index];
                      final isUnlocked = provider.isLessonUnlocked(lesson.id);
                      final isCompleted = provider.userProgress?.isLessonCompleted(lesson.id) ?? false;
                      
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: LessonCard(
                          lesson: lesson,
                          isUnlocked: isUnlocked,
                          isCompleted: isCompleted,
                          onTap: () {
                            if (isUnlocked) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ExerciseScreen(lesson: lesson),
                                ),
                              );
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class LessonCard extends StatelessWidget {
  final Lesson lesson;
  final bool isUnlocked;
  final bool isCompleted;
  final VoidCallback onTap;

  const LessonCard({
    super.key,
    required this.lesson,
    required this.isUnlocked,
    required this.isCompleted,
    required this.onTap,
  });

  IconData _getLessonIcon(LessonType type) {
    switch (type) {
      case LessonType.theory:
        return Icons.menu_book;
      case LessonType.practice:
        return Icons.code;
      case LessonType.challenge:
        return Icons.emoji_events;
      case LessonType.review:
        return Icons.quiz;
      case LessonType.logicQuiz:
        return Icons.balance;
    }
  }

  Color _getLessonColor(LessonType type, BuildContext context) {
    switch (type) {
      case LessonType.theory:
        return Colors.blue;
      case LessonType.practice:
        return Colors.green;
      case LessonType.challenge:
        return Colors.purple;
      case LessonType.review:
        return Colors.orange;
      case LessonType.logicQuiz:
        return Colors.teal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final lessonColor = _getLessonColor(lesson.type, context);
    
    return Card(
      elevation: isUnlocked ? 2 : 0,
      child: InkWell(
        onTap: isUnlocked ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: isUnlocked 
                      ? lessonColor.withAlpha(51)
                      : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getLessonIcon(lesson.type),
                  color: isUnlocked ? lessonColor : Colors.grey,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isUnlocked ? null : Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lesson.description,
                      style: TextStyle(
                        fontSize: 12,
                        color: isUnlocked ? Colors.grey[600] : Colors.grey[400],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 16,
                          color: isUnlocked ? Colors.amber : Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${lesson.xpReward} XP',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isUnlocked ? Colors.amber : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green.withAlpha(51),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.green,
                    size: 24,
                  ),
                )
              else if (!isUnlocked)
                const Icon(Icons.lock, size: 24, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
