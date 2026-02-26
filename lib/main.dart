import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'viewmodels/tractor_view_model.dart';
import 'core/router/app_router.dart';
import 'core/providers/theme_provider.dart';
import 'package:go_router/go_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final savedIndex = prefs.getInt(ThemeProvider.kThemeModeStorageKey);
  final initialTheme = (savedIndex != null &&
          savedIndex >= 0 &&
          savedIndex < ThemeMode.values.length)
      ? ThemeMode.values[savedIndex]
      : ThemeMode.system;
  runApp(MyApp(initialThemeMode: initialTheme));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.initialThemeMode = ThemeMode.system});

  final ThemeMode initialThemeMode;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Store router in state to prevent multiple instances on rebuild
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(initialThemeMode: widget.initialThemeMode),
        ),
        ChangeNotifierProvider(create: (_) {
          final vm = TractorViewModel();
          vm.loadTractorsSync();
          return vm;
        }),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            title: 'IoT Traktor Monitor',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
