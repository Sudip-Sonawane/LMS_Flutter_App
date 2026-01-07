import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/instuctor_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LMS App',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: InstructorDashboard(),
      routes: {
        '/login': (context) => const LoginPlaceholder(),
        '/user-dashboard': (context) => const DashboardPlaceholder(),
      },
    );
  }
}

class LoginPlaceholder extends StatelessWidget {
  const LoginPlaceholder({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Login')), body: const Center(child: Text('Login Screen')));
}

class DashboardPlaceholder extends StatelessWidget {
  const DashboardPlaceholder({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Dashboard')), body: const Center(child: Text('User Dashboard')));
}
