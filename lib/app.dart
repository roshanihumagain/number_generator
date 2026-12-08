
import 'package:flutter/material.dart';
import 'package:number_generator/pages/dashboard_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Higher or Lower',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101426),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7565F5),
          brightness: Brightness.dark,
        ),
      ),
      home: const DashboardPage(),
    );
  }
}
