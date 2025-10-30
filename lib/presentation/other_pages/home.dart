import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/widgets/CustomButton.dart';
import 'package:flutter_application_1/presentation/widgets/animated_theme_switcher.dart';

class HomePage extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;

  const HomePage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: AnimatedThemeSwitcher(
              isDark: isDark,
              onToggle: onToggleTheme,
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Bienvenido al home 👋'),
            const SizedBox(height: 20),

            // 🔹 Usa "child" en lugar de "text"
            CustomButton(
              text: 'Ir a configuración',
              onPressed: () {
                Navigator.pushNamed(context, 'config');
              },
              backgroundColor: theme.colorScheme.primary,
              child: const Text(
                'Ir a configuración',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
