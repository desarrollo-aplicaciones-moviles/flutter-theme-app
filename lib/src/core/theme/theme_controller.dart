import 'package:flutter/material.dart';

class ThemeController {
  final ValueNotifier<ThemeMode> notifier;

  ThemeController({ThemeMode initial = ThemeMode.system}) : notifier = ValueNotifier(initial);

  ThemeMode get mode => notifier.value;

  void toggle() {
    if (notifier.value == ThemeMode.light) {
      notifier.value = ThemeMode.dark;
    } else {
      notifier.value = ThemeMode.light;
    }
  }

  void dispose() => notifier.dispose();
}

class ThemeControllerProvider extends InheritedNotifier<ValueNotifier<ThemeMode>> {
  final ThemeController controller;

  ThemeControllerProvider({Key? key, required this.controller, required Widget child})
      : super(key: key, notifier: controller.notifier, child: child);

  static ThemeController of(BuildContext context) {
    final provider = context.dependOnInheritedWidgetOfExactType<ThemeControllerProvider>();
    if (provider == null) throw StateError('No ThemeControllerProvider found in context');
    return provider.controller;
  }

  @override
  bool updateShouldNotify(covariant InheritedNotifier<ValueNotifier<ThemeMode>> oldWidget) => true;
}
