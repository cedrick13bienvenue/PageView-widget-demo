import 'package:flutter/material.dart';
import 'screens/page_view_screen.dart';

// Entry point — Flutter starts execution here
void main() {
  runApp(const MyApp());
}

// Root widget — configures app-wide theme and sets the home screen
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PageView Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // First screen shown when the app launches
      home: const PageViewScreen(),
    );
  }
}
