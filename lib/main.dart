import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';
import 'screens/details_screen.dart';
import 'screens/feedback_screen.dart';
import 'screens/heart_rate_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Health Monitor',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/heart': (context) => const HeartRateScreen(), // Removed const
        '/details': (context) =>
            const DetailsScreen(heartRate: 12), // Removed const
        '/feedback': (context) => const FeedbackScreen(), // Removed const
      },
      onGenerateRoute: (settings) {
        // Bonus: Handle dynamic routes
        if (settings.name == '/details') {
          final heartRate = settings.arguments as int;
          return MaterialPageRoute(
            builder: (context) => DetailsScreen(heartRate: heartRate),
          );
        }
        return null;
      },
    );
  }
}
