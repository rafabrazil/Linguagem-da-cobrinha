import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'course_selection_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _showGodModeDialog(BuildContext context) {
    final provider = Provider.of<AppProvider>(context, listen: false);
    final passwordController = TextEditingController();
    const godModePassword = 'minekey2000'; // Sua senha secreta

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Modo Deus'),
          content: TextField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Senha',
              hintText: 'Digite a senha de desenvolvedor',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                if (passwordController.text == godModePassword) {
                  provider.toggleGodMode();
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Modo Deus ${provider.godModeEnabled ? "ativado" : "desativado"}!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } else {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Senha incorreta!'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: const Text('Ativar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 1,
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          final courseName = provider.activeCourse.name[0].toUpperCase() + provider.activeCourse.name.substring(1);

          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              _SettingsGroup(
                title: 'APARÊNCIA',
                children: [
                  SwitchListTile(
                    title: const Text('Modo Escuro'),
                    value: provider.themeMode == ThemeMode.dark,
                    onChanged: (value) {
                      provider.toggleTheme();
                    },
                    secondary: Icon(
                      provider.themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _SettingsGroup(
                title: 'CURSO',
                children: [
                  ListTile(
                    title: const Text('Alterar Curso'),
                    subtitle: Text('Curso atual: $courseName'),
                    leading: const Icon(Icons.swap_horiz),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const CourseSelectionScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
               _SettingsGroup(
                title: 'DESENVOLVEDOR',
                children: [
                  ListTile(
                    title: const Text('Modo Deus'),
                    subtitle: Text(
                      provider.godModeEnabled ? 'Ativado' : 'Desativado',
                      style: TextStyle(color: provider.godModeEnabled ? Colors.green : null),
                    ),
                    leading: Icon(
                      provider.godModeEnabled ? Icons.whatshot : Icons.lock_outline,
                      color: provider.godModeEnabled ? Colors.green : null,
                    ),
                    onTap: () => _showGodModeDialog(context),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

// Widget auxiliar para agrupar configurações
class _SettingsGroup extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsGroup({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16.0, bottom: 8.0),
          child: Text(
            title,
            style: textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurface.withAlpha(150),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: theme.dividerColor, width: 1.5),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }
}
