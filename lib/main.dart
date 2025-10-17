import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import '_core/app_routes.dart';
import 'providers/main_provider.dart';
import 'ui/_core/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  MainProvider mainController = MainProvider();

  // final prefs = await SharedPreferences.getInstance();
  // prefs.clear();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => mainController)],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Sonhos da Mamãe",
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.load,
      onGenerateRoute: AppRoutes.generateRoute,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('pt', 'BR'), Locale('en', 'US')],
      theme: AppTheme().theme,
    );
  }
}
