import 'package:flutter/material.dart';

class FormTugasScreen extends StatefulWidget {
  final String namaMataKuliah;

  const FormTugasScreen({super.key, required this.namaMataKuliah});

  @override
  State<FormTugasScreen> createState() => _FormTugasScreenState();
}

class _FormTugasScreenState extends State<FormTugasScreen> {
  final _judulController = TextEditingController();
  bool _sudahMengetik = false;

  @override
  void initState() {
    super.initState();
    _judulController.addListener(() {
      final adaIsi = _judulController.text.trim().isNotEmpty;
      if (adaIsi != _sudahMengetik) {
        setState(() => _sudahMengetik = adaIsi);
      }
    });
  }

  @override
  void dispose() {
    _judulController.dispose();
    super.dispose();
  }

  Future<void> _konfirmasiKeluar() async {
    final keluar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Batalkan Form?'),
        content: const Text(
          'Perubahan yang sudah kamu ketik belum disimpan. Yakin ingin keluar?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Lanjut Menulis'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
              foregroundColor: Colors.white,
            ),
            child: const Text('Ya, Keluar'),
          ),
        ],
      ),
    );

    if (keluar == true && mounted) {
      Navigator.pop(context);
    }
  }

  void _simpanTugas() {
    final judul = _judulController.text.trim();
    if (judul.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul tugas tidak boleh kosong')),
      );
      return;
    }
    // Tutup halaman form sambil mengirim balik teks judul ke DetailMataKuliahScreen
    Navigator.pop(context, judul);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_sudahMengetik,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _sudahMengetik) {
          _konfirmasiKeluar();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F6FA),
        appBar: AppBar(
          title: const Text('Form Tambah Tugas'),
          backgroundColor: const Color(0xFF1E40AF),
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Mata Kuliah: ${widget.namaMataKuliah}',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _judulController,
                decoration: InputDecoration(
                  labelText: 'Judul Tugas',
                  hintText: 'Contoh: Laporan Tugas II Navigasi',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _simpanTugas,
                icon: const Icon(Icons.save_rounded),
                label: const Text('Simpan Tugas'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E40AF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}