import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pylearn/providers/app_provider.dart';
import 'package:pylearn/models/module.dart';
import 'package:pylearn/screens/exercise_screen.dart';

class ModuleScreen extends StatelessWidget {
  final String moduleId;

  const ModuleScreen({super.key, required this.moduleId});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        final Module? module = provider.getModuleById(moduleId);
        final lessons = provider.getLessonsForModule(moduleId);

        if (module == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Módulo não encontrado!')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(module.title),
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: lessons.length,
            itemBuilder: (context, index) {
              final lesson = lessons[index];
              final isUnlocked = provider.isLessonUnlocked(lesson.id);
              final isCompleted = provider.userProgress?.isLessonCompleted(lesson.id) ?? false;

              IconData iconData = Icons.lock;
              Color iconColor = Colors.grey;

              if (isCompleted) {
                iconData = Icons.check_circle;
                iconColor = Colors.green;
              } else if (isUnlocked) {
                iconData = Icons.play_circle_fill;
                iconColor = Theme.of(context).colorScheme.primary;
              }

              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 6.0),
                child: ListTile(
                  leading: Icon(iconData, color: iconColor, size: 36),
                  title: Text(lesson.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${lesson.xpReward} XP'),
                  onTap: isUnlocked
                      ? () {
                          // Navega para a tela de exercício, passando o objeto Lesson completo
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ExerciseScreen(lesson: lesson),
                            ),
                          );
                        }
                      : null,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
