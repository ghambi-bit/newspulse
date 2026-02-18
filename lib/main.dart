import 'package:flutter/material.dart';
import 'package:newspulse/screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NewsPulseApp());
}

class NewsPulseApp extends StatefulWidget {
  const NewsPulseApp({Key? key}) : super(key: key);

  @override
  State<NewsPulseApp> createState() => _NewsPulseAppState();
}

class _NewsPulseAppState extends State<NewsPulseApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NewsPulse',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),
      home: HomeScreen(onThemeChanged: _toggleTheme),
    );
  }
}
