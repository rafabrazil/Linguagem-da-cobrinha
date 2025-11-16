import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class CourseSelectionScreen extends StatelessWidget {
  const CourseSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mudar de Curso'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildCourseCard(
            context: context,
            title: 'Python',
            description: 'Aprenda a linguagem versátil e poderosa.',
            icon: '🐍',
            course: AvailableCourse.python,
            currentCourse: provider.activeCourse,
            onTap: () => _selectCourse(context, provider, AvailableCourse.python),
          ),
          const SizedBox(height: 16),
          _buildCourseCard(
            context: context,
            title: 'JavaScript',
            description: 'Domine a linguagem da web.',
            icon: '📒',
            course: AvailableCourse.javascript,
            currentCourse: provider.activeCourse,
            onTap: () => _selectCourse(context, provider, AvailableCourse.javascript),
          ),
          const SizedBox(height: 16),
          _buildCourseCard(
            context: context,
            title: 'Lógica de Programação',
            description: 'Fortaleça seu raciocínio e pensamento claro.',
            icon: '⚖️',
            course: AvailableCourse.logic,
            currentCourse: provider.activeCourse,
            onTap: () => _selectCourse(context, provider, AvailableCourse.logic),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard({
    required BuildContext context,
    required String title,
    required String description,
    required String icon,
    required AvailableCourse course,
    required AvailableCourse currentCourse,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isSelected = course == currentCourse;

    return Card(
      elevation: isSelected ? 8 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isSelected
            ? BorderSide(color: theme.colorScheme.primary, width: 3)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 48)),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: textTheme.headlineSmall),
                    const SizedBox(height: 4),
                    Text(description, style: textTheme.bodyMedium),
                  ],
                ),
              ),
              if (isSelected)
                const Icon(Icons.check_circle, color: Colors.green, size: 32),
            ],
          ),
        ),
      ),
    );
  }

  void _selectCourse(BuildContext context, AppProvider provider, AvailableCourse newCourse) {
    if (provider.activeCourse != newCourse) {
      provider.changeCourse(newCourse);
      // Go back to the previous screen after selection
      Navigator.of(context).pop();
    }
  }
}
