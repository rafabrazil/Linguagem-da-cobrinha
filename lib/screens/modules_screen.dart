import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/module.dart';
import 'lessons_screen.dart';
// import '../widgets/streak_card.dart'; // Removed import
import 'package:percent_indicator/circular_percent_indicator.dart';

class ModulesScreen extends StatelessWidget {
  const ModulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      body: SafeArea(
        child: Consumer<AppProvider>(
          builder: (context, provider, child) {
            if (!provider.initialized) {
              return const Center(child: CircularProgressIndicator());
            }
            
            final userProgress = provider.userProgress;
            
            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 200,
                  floating: false,
                  pinned: true,
                  title: Text('PyLearn', style: textTheme.titleLarge),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            theme.colorScheme.primary,
                            theme.colorScheme.secondary,
                          ],
                        ),
                      ),
                      child: SafeArea( 
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'PyLearn',
                                style: textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              if (userProgress != null) ...[
                                Text(
                                  'Nível ${userProgress.level}',
                                  style: textTheme.titleMedium?.copyWith(color: Colors.white.withAlpha(230)),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${userProgress.totalXp} XP',
                                  style: textTheme.titleSmall?.copyWith(color: Colors.white.withAlpha(179)),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                
                // The StreakCard was removed, so this SliverToBoxAdapter is no longer needed.

                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 16), // Added top padding
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final module = provider.modules[index];
                        // CORRECTED: Use provider method to respect God Mode
                        final isUnlocked = provider.isModuleUnlocked(module.id);
                        final progress = provider.getModuleProgress(module.id);
                        
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: ModuleCard(
                            module: module,
                            isUnlocked: isUnlocked,
                            progress: progress,
                            onTap: () {
                              if (isUnlocked) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => LessonsScreen(module: module),
                                  ),
                                );
                              }
                            },
                          ),
                        );
                      },
                      childCount: provider.modules.length,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ModuleCard extends StatelessWidget {
  final Module module;
  final bool isUnlocked;
  final int progress;
  final VoidCallback onTap;

  const ModuleCard({
    super.key,
    required this.module,
    required this.isUnlocked,
    required this.progress,
    required this.onTap,
  });

  Color _getDifficultyColor(ModuleDifficulty difficulty, ThemeData theme) {
    switch (difficulty) {
      case ModuleDifficulty.beginner:
        return Colors.green.shade400;
      case ModuleDifficulty.intermediate:
        return Colors.orange.shade400;
      case ModuleDifficulty.advanced:
        return Colors.red.shade400;
      case ModuleDifficulty.expert:
        return Colors.purple.shade400;
    }
  }

  String _getDifficultyText(ModuleDifficulty difficulty) {
    switch (difficulty) {
      case ModuleDifficulty.beginner:
        return 'Iniciante';
      case ModuleDifficulty.intermediate:
        return 'Intermediário';
      case ModuleDifficulty.advanced:
        return 'Avançado';
      case ModuleDifficulty.expert:
        return 'Expert';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final difficultyColor = _getDifficultyColor(module.difficulty, theme);

    if (!isUnlocked) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withAlpha(50),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.colorScheme.onSurface.withAlpha(50), width: 2),
        ),
        child: const Center(
          child: Icon(Icons.lock, size: 48, color: Colors.grey),
        ),
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.colorScheme.onSurface.withAlpha(50), width: 2),
          boxShadow: [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 4, offset: const Offset(0, 2))]
        ),
        child: Row(
          children: [
            CircularPercentIndicator(
              radius: 35,
              lineWidth: 6,
              percent: progress / 100,
              center: Text(
                module.icon,
                style: const TextStyle(fontSize: 32),
              ),
              progressColor: theme.colorScheme.primary,
              backgroundColor: theme.colorScheme.surface,
              circularStrokeCap: CircularStrokeCap.round,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    module.title,
                    style: textTheme.bodyLarge?.copyWith(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    module.description,
                    style: textTheme.bodySmall?.copyWith(fontSize: 8, color: theme.colorScheme.onSurface.withAlpha(150)),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: difficultyColor.withAlpha(50),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: difficultyColor, width: 1),
                        ),
                        child: Text(
                          _getDifficultyText(module.difficulty),
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 6,
                            fontWeight: FontWeight.bold,
                            color: difficultyColor,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '$progress%',
                        style: textTheme.bodyMedium?.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
