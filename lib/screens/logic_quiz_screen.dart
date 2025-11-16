import 'dart:async';
import 'package:flutter/material.dart';
import '../models/lesson.dart';
import 'logic_quiz_results_screen.dart';

class LogicQuizScreen extends StatefulWidget {
  final List<Exercise> exercises;
  final int timePerQuestion; // in seconds

  const LogicQuizScreen({
    super.key,
    required this.exercises,
    required this.timePerQuestion,
  });

  @override
  State<LogicQuizScreen> createState() => LogicQuizScreenState();
}

class LogicQuizScreenState extends State<LogicQuizScreen> with TickerProviderStateMixin {
  int _currentQuestionIndex = 0;
  final List<String> _userAnswers = [];
  Timer? _timer;
  int _timeRemaining = 0;
  late AnimationController _timerAnimationController;

  @override
  void initState() {
    super.initState();
    _timeRemaining = widget.timePerQuestion;
    _timerAnimationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.timePerQuestion),
    )..forward();
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeRemaining > 0) {
        setState(() {
          _timeRemaining--;
        });
      } else {
        handleAnswer(null); // Timeout
      }
    });
  }

  void handleAnswer(String? answer) {
    _timer?.cancel();
    _userAnswers.add(answer ?? '');

    if (_currentQuestionIndex < widget.exercises.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _timeRemaining = widget.timePerQuestion;
        _timerAnimationController.reset();
        _timerAnimationController.forward();
        startTimer();
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => LogicQuizResultsScreen(
            exercises: widget.exercises,
            userAnswers: _userAnswers,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timerAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentExercise = widget.exercises[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz - Pergunta ${_currentQuestionIndex + 1}/${widget.exercises.length}'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: AnimatedBuilder(
            animation: _timerAnimationController,
            builder: (context, child) {
              return LinearProgressIndicator(
                value: 1.0 - _timerAnimationController.value,
                backgroundColor: Colors.grey[300],
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
              );
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentExercise.question,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ...(currentExercise.options ?? []).map((option) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () => handleAnswer(option),
                  child: Text(option, textAlign: TextAlign.center),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
