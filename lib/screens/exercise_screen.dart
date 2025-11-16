import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import '../providers/app_provider.dart';
import '../models/lesson.dart';
import '../widgets/interactive_venn_diagram.dart';

class ExerciseScreen extends StatefulWidget {
  final Lesson lesson;

  const ExerciseScreen({super.key, required this.lesson});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  int _currentExerciseIndex = 0;
  int _correctAnswers = 0;
  String? _selectedAnswer;
  bool _showFeedback = false;
  bool _isCorrect = false;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  Exercise get _currentExercise => widget.lesson.exercises[_currentExerciseIndex];
  bool get _isLastExercise => _currentExerciseIndex == widget.lesson.exercises.length - 1;

  void _checkAnswer() {
    if (_selectedAnswer == null) return;
    
    setState(() {
      _isCorrect = _selectedAnswer!.trim().toLowerCase() == _currentExercise.correctAnswer.toLowerCase();
      _showFeedback = true;
      
      if (_isCorrect) {
        _correctAnswers++;
        _confettiController.play();
      }
    });
  }

  void _nextExercise() {
    if (_isLastExercise) {
      _finishLesson();
    } else {
      setState(() {
        _currentExerciseIndex++;
        _selectedAnswer = null;
        _showFeedback = false;
        _isCorrect = false;
      });
    }
  }

  void _finishLesson() {
    // Avoid division by zero if there are no exercises
    if (widget.lesson.exercises.isEmpty) return;

    final score = (_correctAnswers * 100 / widget.lesson.exercises.length).round();
    final provider = context.read<AppProvider>();
    provider.completeLesson(widget.lesson.id, score);
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: theme.colorScheme.onSurface.withAlpha(50), width: 2),
        ),
        title: Text('🎉 Lição Completa!', style: textTheme.titleMedium?.copyWith(fontSize: 10)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Você acertou $_correctAnswers de ${widget.lesson.exercises.length}!',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(fontSize: 8),
            ),
            const SizedBox(height: 16),
            Text(
              'Pontuação: $score%',
              style: textTheme.headlineSmall?.copyWith(fontSize: 14, color: theme.colorScheme.primary),
            ),
            const SizedBox(height: 8),
            Text(
              '+${(widget.lesson.xpReward * score / 100).round()} XP',
              style: textTheme.titleMedium?.copyWith(fontSize: 12, color: Colors.amber[700]),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
              Navigator.of(context).pop(); // Go back to lessons
            },
            child: Text('Continuar', style: textTheme.labelLarge?.copyWith(fontSize: 8, color: theme.colorScheme.secondary)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    // --- FIX: Handle lessons with no exercises --- 
    if (widget.lesson.exercises.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.lesson.title),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.sentiment_dissatisfied, size: 80, color: Colors.grey),
                const SizedBox(height: 20),
                Text(
                  'Oops!',
                  style: textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Esta lição ainda não possui exercícios. Volte em breve!',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Voltar para Lições'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('${_currentExerciseIndex + 1}/${widget.lesson.exercises.length}', style: textTheme.titleLarge?.copyWith(fontSize: 10)),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                '✓ $_correctAnswers',
                style: textTheme.titleLarge?.copyWith(fontSize: 10, color: Colors.greenAccent),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                LinearProgressIndicator(
                  value: (_currentExerciseIndex + 1) / widget.lesson.exercises.length,
                  backgroundColor: theme.colorScheme.surface,
                  minHeight: 8,
                ),
                
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: theme.colorScheme.onSurface.withAlpha(50), width: 2)
                          ),
                          child: Text(
                            _currentExercise.question,
                            style: textTheme.bodyLarge?.copyWith(fontSize: 10),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        if (_currentExercise.codeTemplate != null)
                          Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(16.0),
                             decoration: BoxDecoration(
                              color: theme.brightness == Brightness.dark ? Colors.black.withAlpha(102) : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: theme.colorScheme.onSurface.withAlpha(50))
                            ),
                            child: Text(
                              _currentExercise.codeTemplate!,
                              style: const TextStyle(fontFamily: 'monospace', fontSize: 14),
                            ),
                          ),
                        
                        ..._buildOptions(),
                        
                        if (_showFeedback)
                          Padding(
                            padding: const EdgeInsets.only(top: 24.0),
                            child: _FeedbackCard(isCorrect: _isCorrect, explanation: _currentExercise.explanation),
                          ),
                      ],
                    ),
                  ),
                ),
                
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    onPressed: _selectedAnswer == null || _selectedAnswer!.isEmpty
                        ? null 
                        : (_showFeedback ? _nextExercise : _checkAnswer),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      textStyle: textTheme.labelLarge?.copyWith(fontSize: 10),
                    ),
                    child: Text(
                      _showFeedback 
                          ? (_isLastExercise ? 'Finalizar' : 'Próxima') 
                          : 'Verificar',
                    ),
                  ),
                ),
              ],
            ),
            
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOptions() {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    if (_currentExercise.type == ExerciseType.interactiveVenn) {
      return [
        InteractiveVennDiagram(
          onAnswerChanged: (answers) {
            setState(() {
              // The question asks for the 'none' value, which is our target answer
              _selectedAnswer = answers['none'];
            });
          },
        ),
      ];
    }

    if (_currentExercise.type == ExerciseType.fillInCode) {
      return [
        TextField(
          style: textTheme.bodyMedium?.copyWith(fontSize: 10),
          decoration: InputDecoration(
            labelText: 'Sua resposta',
            labelStyle: textTheme.bodySmall?.copyWith(fontSize: 8, color: theme.hintColor),
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: theme.colorScheme.surface,
          ),
          onChanged: (value) {
            setState(() {
              _selectedAnswer = value;
            });
          },
          enabled: !_showFeedback,
        ),
      ];
    }
    
    // Fallback to multiple choice
    return (_currentExercise.options ?? []).map((option) {
      final isSelected = _selectedAnswer == option;
      final isCorrectOption = option == _currentExercise.correctAnswer;
      
      Color backgroundColor = theme.colorScheme.surface;
      Color borderColor = theme.colorScheme.onSurface.withAlpha(50);
      Widget? trailingIcon;
      
      if (_showFeedback) {
        if (isCorrectOption) {
          backgroundColor = Colors.green.withAlpha(50);
          borderColor = Colors.green;
          trailingIcon = const Icon(Icons.check_circle, color: Colors.green);
        } else if (isSelected && !_isCorrect) {
          backgroundColor = Colors.red.withAlpha(50);
          borderColor = Colors.red;
          trailingIcon = const Icon(Icons.cancel, color: Colors.red);
        } 
      } else if (isSelected) {
        backgroundColor = theme.colorScheme.primary.withAlpha(50);
        borderColor = theme.colorScheme.primary;
      }
      
      return Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: InkWell(
          onTap: _showFeedback ? null : () => setState(() => _selectedAnswer = option),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: backgroundColor,
              border: Border.all(color: borderColor, width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(option, style: textTheme.bodyMedium?.copyWith(fontSize: 10)),
                ),
                if (trailingIcon != null) ...[
                  const SizedBox(width: 12),
                  trailingIcon,
                ]
              ],
            ),
          ),
        ),
      );
    }).toList();
  }
}

class _FeedbackCard extends StatelessWidget {
  final bool isCorrect;
  final String explanation;

  const _FeedbackCard({required this.isCorrect, required this.explanation});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final color = isCorrect ? Colors.green : Colors.red;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(isCorrect ? Icons.check_circle : Icons.cancel, color: color),
              const SizedBox(width: 8),
              Text(
                isCorrect ? 'Correto!' : 'Incorreto',
                style: textTheme.titleMedium?.copyWith(fontSize: 10, color: color),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(explanation, style: textTheme.bodyMedium?.copyWith(fontSize: 8)),
        ],
      ),
    );
  }
}
