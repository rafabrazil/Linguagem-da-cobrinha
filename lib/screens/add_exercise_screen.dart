import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pylearn/models/lesson.dart';
import 'package:pylearn/models/module.dart';
import 'package:pylearn/providers/app_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddExerciseScreen extends StatefulWidget {
  const AddExerciseScreen({super.key});

  @override
  State<AddExerciseScreen> createState() => _AddExerciseScreenState();
}

class _AddExerciseScreenState extends State<AddExerciseScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedModuleId;
  String? _selectedLessonId;
  final _questionController = TextEditingController();
  final _correctAnswerController = TextEditingController();

  Future<void> _saveExercise() async {
    if (_formKey.currentState!.validate()) {
      final newExercise = Exercise(
        id: 'custom_ex_${DateTime.now().millisecondsSinceEpoch}',
        lessonId: _selectedLessonId!,
        question: _questionController.text,
        type: ExerciseType.multipleChoice,
        correctAnswer: _correctAnswerController.text,
        explanation: 'Explicação padrão',
      );

      final prefs = await SharedPreferences.getInstance();
      final existingExercises = prefs.getStringList('custom_exercises') ?? [];
      existingExercises.add(jsonEncode(newExercise.toJson()));
      await prefs.setStringList('custom_exercises', existingExercises);

      if (mounted) {
        await context.read<AppProvider>().reloadData();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Exercício salvo com sucesso!')),
        );
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final modules = provider.modules;
    final List<Lesson> lessons = _selectedModuleId == null
        ? []
        : provider.getLessonsForModule(_selectedModuleId!);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Novo Exercício'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: _selectedModuleId,
                hint: const Text('Selecione um Módulo'),
                items: modules.map((Module module) {
                  return DropdownMenuItem<String>(
                    value: module.id,
                    child: Text(module.title),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedModuleId = newValue;
                    _selectedLessonId = null;
                  });
                },
                validator: (value) => value == null ? 'Campo obrigatório' : null,
              ),
              if (_selectedModuleId != null)
                DropdownButtonFormField<String>(
                  value: _selectedLessonId,
                  hint: const Text('Selecione uma Lição'),
                  items: lessons.map((Lesson lesson) {
                    return DropdownMenuItem<String>(
                      value: lesson.id,
                      child: Text(lesson.title),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedLessonId = newValue;
                    });
                  },
                  validator: (value) => value == null ? 'Campo obrigatório' : null,
                ),
              TextFormField(
                controller: _questionController,
                decoration: const InputDecoration(labelText: 'Pergunta'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira uma pergunta';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _correctAnswerController,
                decoration: const InputDecoration(labelText: 'Resposta Correta'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira a resposta correta';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveExercise,
                child: const Text('Salvar Exercício'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
