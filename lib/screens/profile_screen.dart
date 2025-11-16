import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:percent_indicator/percent_indicator.dart';

import '../providers/app_provider.dart';
import '../models/user_progress.dart';
import 'achievements_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Consumer<AppProvider>(
          builder: (context, provider, child) {
            final userProgress = provider.userProgress;

            if (!provider.initialized || userProgress == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ProfileHeader(userProgress: userProgress),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: _StatsGrid(userProgress: userProgress),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: _ModuleProgressChart(provider: provider),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: _RecentAchievements(provider: provider),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final UserProgress userProgress;

  const _ProfileHeader({required this.userProgress});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final xpForNextLevel = userProgress.xpForNextLevel;
    final currentLevelXp = userProgress.xpInCurrentLevel;
    final progress = (xpForNextLevel > 0) ? currentLevelXp / xpForNextLevel : 0.0;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 16, 32),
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
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.white, size: 28),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          CircleAvatar(
            radius: 50,
            backgroundColor: theme.colorScheme.primary.withAlpha(100),
            child: Text(
              '${userProgress.level}',
              style: textTheme.headlineLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Estudante de Python',
            style: textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            'Nível ${userProgress.level}',
            style: textTheme.titleMedium?.copyWith(color: Colors.white.withAlpha(179)),
          ),
          const SizedBox(height: 24),
          LinearPercentIndicator(
            percent: progress,
            lineHeight: 12,
            backgroundColor: Colors.white.withAlpha(51),
            progressColor: Colors.amberAccent,
            barRadius: const Radius.circular(6),
          ),
          const SizedBox(height: 8),
          Text(
            '$currentLevelXp / $xpForNextLevel XP para o próximo nível',
            style: textTheme.bodySmall?.copyWith(color: Colors.white.withAlpha(179)),
          ),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final UserProgress userProgress;

  const _StatsGrid({required this.userProgress});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _StatCard(
          icon: Icons.star,
          label: 'XP Total',
          value: '${userProgress.totalXp}',
          color: Colors.yellow.shade700,
        ),
        _StatCard(
          icon: Icons.school,
          label: 'Lições',
          value: '${userProgress.completedLessons.length}',
          color: Colors.blue.shade400,
        ),
        _StatCard(
          icon: Icons.local_fire_department,
          label: 'Sequência',
          value: '${userProgress.currentStreak} dias',
          color: Colors.orange.shade600,
        ),
        _StatCard(
          icon: Icons.emoji_events,
          label: 'Conquistas',
          value: '${userProgress.achievements.length}',
          color: Colors.purple.shade400,
        ),
      ],
    );
  }
}

class _ModuleProgressChart extends StatelessWidget {
  final AppProvider provider;

  const _ModuleProgressChart({required this.provider});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Progresso nos Módulos', style: textTheme.titleMedium?.copyWith(fontSize: 10)),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100,
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final module = provider.modules[group.x.toInt()];
                        return BarTooltipItem(
                          '${module.title}\n${rod.toY.toInt()}% completo',
                          textTheme.bodySmall!.copyWith(color: Colors.white, fontSize: 8),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final moduleIndex = value.toInt();
                          if (moduleIndex >= 0 && moduleIndex < provider.modules.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(provider.modules[moduleIndex].icon, style: const TextStyle(fontSize: 24)),
                            );
                          }
                          return const Text('');
                        },
                        reservedSize: 32,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          if (value % 25 == 0) {
                            return Text('${value.toInt()}%', style: textTheme.bodySmall?.copyWith(fontSize: 8));
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  barGroups: provider.modules.asMap().entries.map((entry) {
                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: provider.getModuleProgress(entry.value.id).toDouble(),
                          color: theme.colorScheme.primary,
                          width: 22,
                          borderRadius: const BorderRadius.all(Radius.circular(2)),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentAchievements extends StatelessWidget {
  final AppProvider provider;

  const _RecentAchievements({required this.provider});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final unlockedAchievements = provider.getUnlockedAchievements();
    if (unlockedAchievements.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Conquistas Recentes', style: textTheme.titleMedium?.copyWith(fontSize: 10)),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AchievementsScreen()),
                );
              },
              child: Text('Ver todas', style: textTheme.bodySmall?.copyWith(fontSize: 8, color: Theme.of(context).colorScheme.secondary)),
            )
          ],
        ),
        const SizedBox(height: 8),
        ...unlockedAchievements.reversed.take(3).map(
          (achievement) => Card(
            child: ListTile(
              leading: Text(achievement.icon, style: const TextStyle(fontSize: 24)),
              title: Text(achievement.title, style: textTheme.bodyMedium?.copyWith(fontSize: 8)),
              subtitle: Text(achievement.description, style: textTheme.bodySmall?.copyWith(fontSize: 6)),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(
              value,
              style: textTheme.titleLarge?.copyWith(fontSize: 10),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                fontSize: 8,
                color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
