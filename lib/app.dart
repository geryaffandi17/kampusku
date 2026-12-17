import 'package:flutter/material.dart';
import 'routes/app_routes.dart';

class KampusKuApp extends StatelessWidget {
  const KampusKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kampusku',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
      ),
      initialRoute: AppRoutes.beranda,
      onGenerateRoute: AppRoutes.generate,
    );
  }
}