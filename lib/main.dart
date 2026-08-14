import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/root_shell.dart';
import 'state/app_state.dart';
import 'theme/brand.dart';

void main() {
  runApp(const SwipeDealApp());
}

class SwipeDealApp extends StatefulWidget {
  const SwipeDealApp({super.key});

  @override
  State<SwipeDealApp> createState() => _SwipeDealAppState();
}

class _SwipeDealAppState extends State<SwipeDealApp> {
  final AppState _appState = AppState();

  @override
  void initState() {
    super.initState();
    _appState.load();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _appState,
      child: Consumer<AppState>(
        builder: (context, appState, _) {
          return MaterialApp(
            title: 'SwipeDeal',
            debugShowCheckedModeBanner: false,
            theme: Brand.light(),
            darkTheme: Brand.dark(),
            themeMode: appState.isDarkModeEnabled ? ThemeMode.dark : ThemeMode.light,
            home: const RootShell(),
          );
        },
      ),
    );
  }
}
