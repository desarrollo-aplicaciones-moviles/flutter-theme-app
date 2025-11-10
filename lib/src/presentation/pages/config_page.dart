import 'package:flutter/material.dart';

class ConfigPage extends StatelessWidget {
  const ConfigPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Crear un tema local para demostrar la sobreescritura local
    final local = Theme.of(context).copyWith(
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
      ),
      appBarTheme: Theme.of(context).appBarTheme.copyWith(backgroundColor: Colors.orange.shade700),
    );

    return Theme(
      data: local,
      child: Scaffold(
        appBar: AppBar(title: const Text('Configuración (tema local)')),
        body: Center(
          child: ElevatedButton(onPressed: () {}, child: const Text('Botón usa tema local')),
        ),
      ),
    );
  }
}
