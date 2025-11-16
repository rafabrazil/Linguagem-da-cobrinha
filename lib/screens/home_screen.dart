import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pylearn/providers/app_provider.dart';
import 'package:pylearn/screens/admin_screen.dart';
import 'package:pylearn/screens/module_screen.dart';
import 'package:percent_indicator/percent_indicator.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          if (!provider.initialized) {
            return const Center(child: CircularProgressIndicator());
          }

          final courseName = provider.activeCourse.name[0].toUpperCase() + provider.activeCourse.name.substring(1);

          return CustomScrollView(
            slivers: <Widget>[
              SliverAppBar(
                pinned: true,
                expandedHeight: 150.0,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.admin_panel_settings),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AdminScreen()),
                      );
                    },
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    'Curso de $courseName',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  centerTitle: true,
                  titlePadding: const EdgeInsets.only(bottom: 16),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(16.0),
                sliver: SliverList(delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final module = provider.modules[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: _ModuleListItem(module: module),
                    );
                  },
                  childCount: provider.modules.length,
                )),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ModuleListItem extends StatelessWidget {
  final dynamic module;

  const _ModuleListItem({required this.module});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isUnlocked = provider.isModuleUnlocked(module.id);
    final progress = provider.getModuleProgress(module.id);
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: isUnlocked
          ? () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ModuleScreen(moduleId: module.id)),
              );
            }
          : null,
      child: Opacity(
        opacity: isUnlocked ? 1.0 : 0.6,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.0),
            gradient: LinearGradient(
              colors: isUnlocked
                  ? [
                      theme.colorScheme.primary.withAlpha(20),
                      theme.colorScheme.secondary.withAlpha(20),
                    ]
                  : [
                      theme.disabledColor.withAlpha(10),
                      theme.disabledColor.withAlpha(10),
                    ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: theme.dividerColor, width: 1.5),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircularPercentIndicator(
                  radius: 35.0,
                  lineWidth: 6.0,
                  percent: progress / 100,
                  center: isUnlocked
                      ? Text(module.icon, style: const TextStyle(fontSize: 30))
                      : Icon(Icons.lock, color: theme.iconTheme.color, size: 30),
                  backgroundColor: theme.colorScheme.surface,
                  progressColor: theme.colorScheme.primary,
                  circularStrokeCap: CircularStrokeCap.round,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        module.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        module.description,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.textTheme.bodyMedium?.color?.withAlpha(178),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 10),
                      if (isUnlocked)
                        LinearPercentIndicator(
                          percent: progress / 100,
                          lineHeight: 6.0,
                          backgroundColor: theme.colorScheme.surface,
                          progressColor: theme.colorScheme.secondary,
                          barRadius: const Radius.circular(3),
                          padding: EdgeInsets.zero,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
