import 'dart:io';
import 'package:eko_igi/utils/locator.dart';
import 'package:eko_igi/utils/theme_manager.dart';
import 'package:eko_igi/view_model/auth_view_model/auth_view_model.dart';
import 'package:eko_igi/view_model/page_view_model/page-view-model.dart';
import 'package:eko_igi/view_model/settings_view_model/settings_view_model.dart';
import 'package:eko_igi/view_model/tree_view_model/tree_view_model.dart';
import 'package:eko_igi/views/onboarding/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';

import 'dart:io';
import 'package:eko_igi/utils/locator.dart';
import 'package:eko_igi/utils/theme_manager.dart';
import 'package:eko_igi/view_model/auth_view_model/auth_view_model.dart';
import 'package:eko_igi/view_model/page_view_model/page-view-model.dart';
import 'package:eko_igi/view_model/settings_view_model/settings_view_model.dart';
import 'package:eko_igi/view_model/tree_view_model/tree_view_model.dart';
import 'package:eko_igi/views/onboarding/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

Future<void> main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();

    // Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Set up locator
    setUpLocator();

    // Get directory
    Directory tempDir = await getApplicationDocumentsDirectory();

    runApp(const MyInitialWidget());
  } catch (e) {
    print('Initialization error: $e');
  }
}

class MyInitialWidget extends StatelessWidget {
  const MyInitialWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PageViewModel()),
        ChangeNotifierProvider(create: (_) => SettingsViewModel()),
        ChangeNotifierProvider(create: (_) => TreeViewModel()),
        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
          lazy: false,
        ),
      ],
      child: const MyApp(),
    );
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  static void setLocale(BuildContext context, Locale newLocale) {
    _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsViewModel>(
      builder: (context, settings, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(context),
          darkTheme: AppTheme.darkTheme(context),
          themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          locale: _locale,
          home: const SplashScreen(),
        );
      },
    );
  }
}


