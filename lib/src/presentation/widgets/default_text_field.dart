import 'package:flutter/material.dart';
import '../../core/theme/theme.dart';

class DefaultTextField extends StatelessWidget {
  final String label;
  final IconData icon;
  final Function(String) onChanged;
  final bool obscureText;

  const DefaultTextField({super.key, required this.label, required this.icon, required this.onChanged, this.obscureText = false});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onBackground;
    final custom = CustomTheme.of(context);

    return TextField(
      obscureText: obscureText,
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: custom.fieldFillColor,
        label: Text(label, style: TextStyle(color: custom.accentTextColor ?? color)),
        prefixIcon: Icon(icon, color: custom.accentTextColor ?? color),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(custom.borderRadius ?? 8.0),
          borderSide: BorderSide(color: (custom.accentTextColor ?? color).withOpacity(0.6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(custom.borderRadius ?? 8.0),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
        ),
      ),
      style: TextStyle(color: custom.accentTextColor ?? color),
    );
  }
}
