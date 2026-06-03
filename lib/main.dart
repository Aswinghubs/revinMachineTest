import 'package:flutter/material.dart';
import 'package:revinagriproject/controller/gridController.dart';
import 'package:provider/provider.dart';
import 'package:revinagriproject/viewPage/dashboardScreen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => GridProvider(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardScreen(),
    );
  }
}
