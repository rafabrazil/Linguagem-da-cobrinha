import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pylearn/models/lesson.dart';
import 'package:pylearn/models/module.dart';
import 'package:pylearn/providers/app_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddLessonScreen extends StatefulWidget {
  const AddLessonScreen({super.key});

  @override
  State<AddLessonScreen> createState() => _AddLessonScreenState();
}

class _AddLessonScreenState extends State<AddLessonScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedModuleId;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  Future<void> _saveLesson() async {
    if (_formKey.currentState!.validate()) {
      final newLesson = Lesson(
        id: 'custom_ls_${DateTime.now().millisecondsSinceEpoch}',
        moduleId: _selectedModuleId!,
        title: _titleController.text,
        description: _descriptionController.text,
        orderIndex: 99, // Or handle order dynamically
        xpReward: 50, // Or add a field
        exercises: [],
        type: LessonType.theory, // Or add a dropdown
      );

      final prefs = await SharedPreferences.getInstance();
      
      // Save the new lesson
      final existingLessons = prefs.getStringList('custom_lessons') ?? [];
      existingLessons.add(jsonEncode(newLesson.toJson()));
      await prefs.setStringList('custom_lessons', existingLessons);
      
      // Find the module and add the new lesson's ID to it
      final modulesString = prefs.getStringList('custom_modules') ?? [];
      final modules = modulesString.map((s) => Module.fromJson(jsonDecode(s))).toList();
      final moduleIndex = modules.indexWhere((m) => m.id == _selectedModuleId);

      if (moduleIndex != -1) {
        final module = modules[moduleIndex];
        module.lessonIds.add(newLesson.id);
        modulesString[moduleIndex] = jsonEncode(module.toJson());
        await prefs.setStringList('custom_modules', modulesString);
      }

      if (mounted) {
        await context.read<AppProvider>().reloadData();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lição salva com sucesso!')),
        );
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final modules = context.watch<AppProvider>().modules;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Nova Lição'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: _selectedModuleId,
                hint: const Text('Selecione o Módulo'),
                items: modules.map((module) {
                  return DropdownMenuItem<String>(
                    value: module.id,
                    child: Text(module.title),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedModuleId = value;
                  });
                },
                validator: (value) => value == null ? 'Selecione um módulo' : null,
              ),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Título da Lição'),
                validator: (value) => value!.isEmpty ? 'Insira um título' : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Descrição da Lição'),
                validator: (value) => value!.isEmpty ? 'Insira uma descrição' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveLesson,
                child: const Text('Salvar Lição'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
