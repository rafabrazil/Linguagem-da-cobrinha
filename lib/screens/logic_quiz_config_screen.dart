import 'package:flutter/material.dart';
import '../models/lesson.dart';
import 'logic_quiz_screen.dart';

class LogicQuizConfigScreen extends StatefulWidget {
  final List<Lesson> lessons;

  const LogicQuizConfigScreen({super.key, required this.lessons});

  @override
  State<LogicQuizConfigScreen> createState() => LogicQuizConfigScreenState();
}

class LogicQuizConfigScreenState extends State<LogicQuizConfigScreen> {
  double _numberOfQuestions = 5;
  double _timePerQuestion = 30; // in seconds

  @override
  Widget build(BuildContext context) {
    final allExercises = widget.lessons.expand((lesson) => lesson.exercises).toList();
    final maxQuestions = allExercises.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurar Quiz de Lógica'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Número de Perguntas:', style: Theme.of(context).textTheme.titleLarge),
            Slider(
              value: _numberOfQuestions,
              min: 1,
              max: maxQuestions.toDouble(),
              divisions: maxQuestions > 1 ? maxQuestions - 1 : 1,
              label: _numberOfQuestions.round().toString(),
              onChanged: (value) {
                setState(() {
                  _numberOfQuestions = value;
                });
              },
            ),
            Center(child: Text('${_numberOfQuestions.round()} perguntas', style: Theme.of(context).textTheme.titleMedium)),
            
            const SizedBox(height: 40),

            Text('Tempo por Pergunta (segundos):', style: Theme.of(context).textTheme.titleLarge),
            Slider(
              value: _timePerQuestion,
              min: 10, // 10 seconds
              max: 120, // 2 minutes
              divisions: 11,
              label: _timePerQuestion.round().toString(),
              onChanged: (value) {
                setState(() {
                  _timePerQuestion = value;
                });
              },
            ),
            Center(child: Text('${_timePerQuestion.round()} segundos', style: Theme.of(context).textTheme.titleMedium)),

            const Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                final selectedExercises = (allExercises..shuffle()).take(_numberOfQuestions.round()).toList();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LogicQuizScreen(
                      exercises: selectedExercises,
                      timePerQuestion: _timePerQuestion.round(),
                    ),
                  ),
                );
              },
              child: const Text('Começar!'),
            ),
          ],
        ), 
      ),
    );
  }
}
