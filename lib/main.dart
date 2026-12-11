import 'package:material_ui/material_ui.dart';

import 'screens/main_shell.dart';

void main() {
  runApp(const BitirmeApp());
}

class BitirmeApp extends StatelessWidget {
  const BitirmeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'İzleTakip',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      home: const MainShell(),
    );
  }
}
