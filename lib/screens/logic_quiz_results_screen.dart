import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/lesson.dart';

class LogicQuizResultsScreen extends StatelessWidget {
  final List<Exercise> exercises;
  final List<String> userAnswers;

  const LogicQuizResultsScreen({
    super.key,
    required this.exercises,
    required this.userAnswers,
  });

  @override
  Widget build(BuildContext context) {
    int correctAnswers = 0;
    for (int i = 0; i < exercises.length; i++) {
      if (userAnswers[i] == exercises[i].correctAnswer) {
        correctAnswers++;
      }
    }
    final double score = (correctAnswers / exercises.length) * 100;

    return DefaultTabController(
      length: 2, // Results and Statistics
      child: Scaffold(
        appBar: AppBar(
          title: Text('Resultado do Quiz: ${score.toStringAsFixed(0)}%'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Resultados', icon: Icon(Icons.list_alt)),
              Tab(text: 'Estatísticas', icon: Icon(Icons.pie_chart)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildResultsList(context),
            _buildStatisticsChart(context, correctAnswers, exercises.length - correctAnswers),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Voltar para as Lições'),
          ),
        ),
      ),
    );
  }

  Widget _buildResultsList(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: exercises.length,
      itemBuilder: (context, index) {
        final exercise = exercises[index];
        final userAnswer = userAnswers[index];
        final isCorrect = userAnswer == exercise.correctAnswer;

        return Card(
          color: isCorrect ? Colors.green.shade50 : Colors.red.shade50,
          margin: const EdgeInsets.only(bottom: 12.0),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${index + 1}. ${exercise.question}', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text('Sua resposta: $userAnswer', style: TextStyle(color: isCorrect ? Colors.green : Colors.red)),
                if (!isCorrect) Text('Resposta correta: ${exercise.correctAnswer}'),
                const SizedBox(height: 8),
                Text(exercise.explanation, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatisticsChart(BuildContext context, int correct, int incorrect) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Desempenho Geral', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 24),
          SizedBox(
            height: 250,
            child: PieChart(
              PieChartData(
                sections: [
                  PieChartSectionData(
                    color: Colors.green,
                    value: correct.toDouble(),
                    title: '$correct Acertos',
                    radius: 80,
                    titleStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  PieChartSectionData(
                    color: Colors.red,
                    value: incorrect.toDouble(),
                    title: '$incorrect Erros',
                    radius: 80,
                    titleStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ],
                borderData: FlBorderData(show: false),
                sectionsSpace: 4,
                centerSpaceRadius: 40,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
