import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'providers/storage_provider.dart';

Future<void> main() async {
  /// ожидаем инициализации модуля взаимодействия с нативным кодом
  WidgetsFlutterBinding.ensureInitialized();

  // Show a loading indicator before running the full app
  // The platform's loading screen will be used while awaiting if you omit this.
  // runApp(const LoadingScreen());

  /// инициализируем локальное хранилище
  final sharedStorage = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        storageProvider.overrideWithValue(
          Storage(sharedStorage: sharedStorage),
        ),
      ],
      child: const App(),
    ),
  );
}
