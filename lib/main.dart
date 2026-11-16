import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'config/app_config.dart';
import 'config/dependency_injector.dart';
import 'screens/login_screen.dart';
import 'utils/app_logger.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    AppLogger.warning('File .env tidak ditemukan; gunakan konfigurasi default.');
  }
  if (!AppConfig.isConfigured()) {
    AppLogger.warning('BASE_URL belum dikonfigurasi.');
  }
  DependencyInjector.initialize();
  runApp(const SecureHttpApp());
}

class SecureHttpApp extends StatelessWidget {
  const SecureHttpApp({super.key});

  @override
  Widget build(BuildContext context) => DependencyScope(
        child: MaterialApp(
          title: 'SecureSpace',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF6558E8),
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFF6F7FC),
            fontFamily: 'Roboto',
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFF6F7FC),
              surfaceTintColor: Colors.transparent,
              elevation: 0,
            ),
            cardTheme: CardThemeData(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
                side: const BorderSide(color: Color(0xFFEDEEF5)),
              ),
            ),
          ),
          home: const LoginScreen(),
        ),
      );
}
