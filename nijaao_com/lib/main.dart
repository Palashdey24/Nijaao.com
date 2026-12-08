import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/app/core/theme/app_theme.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';
import 'package:nijaao_com/app/core/routing/app_router.dart';
import 'package:nijaao_com/app/services/firebase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.initialize();
  runApp(const ProviderScope(child: NijaaoApp()));
}

class NijaaoApp extends StatelessWidget {
  const NijaaoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '${AppConstants.appName} — ${AppConstants.tagline}',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}
