import 'package:flutter/material.dart';
import '../../widgets/default_text_field.dart';
import '../../../core/theme/theme_controller.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeControllerProvider.of(context);
    final isDark = controller.mode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                const Icon(Icons.light_mode, size: 18),
                Switch(
                  value: isDark,
                  onChanged: (_) => controller.toggle(),
                ),
                const Icon(Icons.dark_mode, size: 18),
              ],
            ),
          )
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.person_add, size: 96, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 8),
              const Text('Crear cuenta', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 16),
              DefaultTextField(label: 'Nombre completo', icon: Icons.person, onChanged: (v) {}),
              const SizedBox(height: 12),
              DefaultTextField(label: 'Correo electrónico', icon: Icons.email, onChanged: (v) {}),
              const SizedBox(height: 12),
              DefaultTextField(label: 'Contraseña', icon: Icons.lock, onChanged: (v) {}, obscureText: true),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Simple behaviour: after register, go back to login
                    Navigator.pop(context);
                  },
                  child: const Text('Registrarse'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
