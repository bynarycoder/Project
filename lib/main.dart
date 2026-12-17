import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/services/notification_service.dart';
import 'core/theme/app_theme.dart';
import 'features/wallet/presentation/pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialization failure should not prevent the local demo from opening.
  try {
    await NotificationService.instance.initialize();
  } catch (error) {
    debugPrint('Notification setup failed: $error');
  }
  runApp(const ProviderScope(child: NairaDemoApp()));
}

class NairaDemoApp extends StatelessWidget {
  const NairaDemoApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Naira Demo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const HomePage(),
      );
}
