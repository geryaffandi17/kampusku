import 'package:flutter/material.dart';
import '../models/mata_kuliah.dart';
import '../screens/beranda_screen.dart';
import '../screens/detail_mata_kuliah_screen.dart';
import '../screens/form_tugas_screen.dart';

class AppRoutes {
  static const String beranda = '/';
  static const String detail = '/detail';
  static const String formTugas = '/form-tugas';

  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case beranda:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const BerandaScreen(),
        );

      case detail:
        final mk = settings.arguments;
        if (mk is MataKuliah) {
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => DetailMataKuliahScreen(mataKuliah: mk),
          );
        }
        return _errorRoute('Data mata kuliah tidak valid.');

      case formTugas:
        final namaMk = settings.arguments is String
            ? settings.arguments as String
            : 'Mata Kuliah';
        return MaterialPageRoute<String>(
          settings: settings,
          builder: (_) => FormTugasScreen(namaMataKuliah: namaMk),
        );

      default:
        return _errorRoute('Rute "${settings.name}" tidak ditemukan.');
    }
  }

  static Route<dynamic> _errorRoute(String pesan) {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        backgroundColor: const Color(0xFFF4F6FA),
        appBar: AppBar(
          title: const Text('Halaman Tidak Ditemukan'),
          backgroundColor: const Color(0xFF1E40AF),
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  size: 72,
                  color: Color(0xFFEA580C),
                ),
                const SizedBox(height: 16),
                const Text(
                  '404 - Halaman Error',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  pesan,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      beranda,
                          (route) => false,
                    );
                  },
                  icon: const Icon(Icons.home_rounded),
                  label: const Text('Kembali ke Beranda'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E40AF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}