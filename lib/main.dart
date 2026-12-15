import 'package:flutter/material.dart';
import 'app/theme/app_theme.dart';
import 'core/constants/bossnex_constants.dart';
import 'core/network/supabase_config.dart';
import 'features/marketplace/presentation/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  runApp(const BossnexApp());
}

class BossnexApp extends StatelessWidget {
  const BossnexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: BossnexConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
