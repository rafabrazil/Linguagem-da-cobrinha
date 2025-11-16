import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pylearn/models/module.dart';
import 'package:pylearn/providers/app_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddModuleScreen extends StatefulWidget {
  const AddModuleScreen({super.key});

  @override
  State<AddModuleScreen> createState() => _AddModuleScreenState();
}

class _AddModuleScreenState extends State<AddModuleScreen> {
  final _formKey = GlobalKey<FormState>();
  AvailableCourse? _selectedCourse;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _iconController = TextEditingController();

  Future<void> _saveModule() async {
    if (_formKey.currentState!.validate()) {
      final newModule = Module(
        id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
        title: _titleController.text,
        description: _descriptionController.text,
        icon: _iconController.text,
        orderIndex: 99,
        difficulty: ModuleDifficulty.beginner,
        lessonIds: [],
        totalXp: 0,
        course: _selectedCourse!,
      );

      final prefs = await SharedPreferences.getInstance();
      final existingModules = prefs.getStringList('custom_modules') ?? [];
      existingModules.add(jsonEncode(newModule.toJson()));
      await prefs.setStringList('custom_modules', existingModules);

      if (mounted) {
        await context.read<AppProvider>().reloadData();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Módulo salvo com sucesso!')),
        );
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Novo Módulo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<AvailableCourse>(
                value: _selectedCourse,
                hint: const Text('Selecione o Curso'),
                items: AvailableCourse.values.map((course) {
                  return DropdownMenuItem<AvailableCourse>(
                    value: course,
                    child: Text(course.name),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCourse = value;
                  });
                },
                validator: (value) => value == null ? 'Selecione um curso' : null,
              ),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Título'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira um título';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Descrição'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira uma descrição';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _iconController,
                decoration: const InputDecoration(labelText: 'Ícone (Emoji)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira um ícone';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveModule,
                child: const Text('Salvar Módulo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
