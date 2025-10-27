import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:color_scheme/view/main_page.dart';
import 'core/notifier/theme.notifier.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeNotifier())],
      child: Consumer<ThemeNotifier>(
        builder: (context, themeNotifier, child) {
          return MaterialApp(
            title: 'Theme Selector Demo',
            theme: themeNotifier.currentThemeData,
            debugShowCheckedModeBanner: false,
            home: const MyHomePage(title: 'Theme Selector Demo Page'),
          );
        },
      ),
    );
  }
}
