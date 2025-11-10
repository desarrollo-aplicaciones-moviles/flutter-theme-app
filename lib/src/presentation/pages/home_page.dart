import 'package:flutter/material.dart';
import '../../core/theme/theme_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeControllerProvider.of(context);
    final isDark = controller.mode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('¡Hola!', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Claro'),
                Switch(
                  value: isDark,
                  onChanged: (_) => controller.toggle(),
                ),
                const Text('Oscuro'),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, 'config'), child: const Text('Configuración')),
          ],
        ),
      ),
    );
  }
}
