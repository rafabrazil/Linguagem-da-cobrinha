import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pylearn/providers/app_provider.dart';
import 'package:pylearn/screens/add_exercise_screen.dart';
import 'package:pylearn/screens/add_lesson_screen.dart';
import 'package:pylearn/screens/add_module_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Gerenciar Conteúdo'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Módulos'),
              Tab(text: 'Lições'),
              Tab(text: 'Exercícios'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildModuleList(context, provider),
            _buildLessonList(context, provider),
            _buildExerciseList(context, provider),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Adicionar Novo Conteúdo'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.library_add),
                      title: const Text('Adicionar Módulo'),
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AddModuleScreen()),
                        ).then((_) => provider.reloadData());
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.class_),
                      title: const Text('Adicionar Lição'),
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AddLessonScreen()),
                        ).then((_) => provider.reloadData());
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.post_add),
                      title: const Text('Adicionar Exercício'),
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AddExerciseScreen()),
                        ).then((_) => provider.reloadData());
                      },
                    ),
                  ],
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildModuleList(BuildContext context, AppProvider provider) {
    final customModules = provider.modules.where((m) => m.id.startsWith('custom_')).toList();
    return ListView.builder(
      itemCount: customModules.length,
      itemBuilder: (context, index) {
        final module = customModules[index];
        return ListTile(
          title: Text(module.title),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _confirmDelete(context, 'módulo', () => provider.deleteModule(module.id)),
          ),
        );
      },
    );
  }

  Widget _buildLessonList(BuildContext context, AppProvider provider) {
    final customLessons = provider.lessons.where((l) => l.id.startsWith('custom_')).toList();
    return ListView.builder(
      itemCount: customLessons.length,
      itemBuilder: (context, index) {
        final lesson = customLessons[index];
        return ListTile(
          title: Text(lesson.title),
          subtitle: Text('Módulo: ${provider.getModuleById(lesson.moduleId)?.title ?? 'N/A'}'),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => _confirmDelete(context, 'lição', () => provider.deleteLesson(lesson.id)),
          ),
        );
      },
    );
  }

  Widget _buildExerciseList(BuildContext context, AppProvider provider) {
    return const Center(child: Text('Gerenciamento de exercícios em breve.'));
  }

  void _confirmDelete(BuildContext context, String itemName, VoidCallback onDelete) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirmar Exclusão'),
          content: Text('Você tem certeza que deseja excluir este $itemName?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Excluir', style: TextStyle(color: Colors.red)),
              onPressed: () {
                onDelete();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
