import 'package:flutter/material.dart';
import '../models/mata_kuliah.dart';
import '../routes/app_routes.dart';

class DetailMataKuliahScreen extends StatefulWidget {
  final MataKuliah mataKuliah;

  const DetailMataKuliahScreen({super.key, required this.mataKuliah});

  @override
  State<DetailMataKuliahScreen> createState() => _DetailMataKuliahScreenState();
}

class _DetailMataKuliahScreenState extends State<DetailMataKuliahScreen> {
  final List<String> _daftarTugas = [];
  static const _primary = Color(0xFF1565C0);

  Future<void> _tambahTugas() async {
    final hasil = await Navigator.pushNamed(
      context,
      AppRoutes.formTugas,
      arguments: widget.mataKuliah.nama,
    );

    if (!mounted) return;
    if (hasil is String && hasil.trim().isNotEmpty) {
      setState(() {
        _daftarTugas.add(hasil.trim());
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tugas "$hasil" berhasil ditambahkan')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mk = widget.mataKuliah;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          mk.nama,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Info mata kuliah
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mk.kode,
                  style: const TextStyle(
                    color: _primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  mk.nama,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.calendar_today_outlined, size: 15, color: Colors.grey.shade600),
                    const SizedBox(width: 6),
                    Text('Hari ${mk.hari}', style: TextStyle(color: Colors.grey.shade700)),
                    const SizedBox(width: 16),
                    Icon(Icons.timelapse_outlined, size: 15, color: Colors.grey.shade600),
                    const SizedBox(width: 6),
                    Text('${mk.sks} SKS', style: TextStyle(color: Colors.grey.shade700)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Daftar Tugas',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
              Text(
                '${_daftarTugas.length} tugas',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ],
          ),
          const SizedBox(height: 10),

          if (_daftarTugas.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  Icon(Icons.assignment_outlined, size: 40, color: Colors.grey.shade400),
                  const SizedBox(height: 8),
                  Text(
                    'Belum ada tugas untuk mata kuliah ini.',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  ),
                ],
              ),
            )
          else
            for (final tugas in _daftarTugas)
              Card(
                elevation: 0,
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.grey.shade200),
                ),
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: _primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.check_rounded, color: _primary, size: 18),
                  ),
                  title: Text(
                    tugas,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ),

          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, '/salah');
            },
            icon: const Icon(Icons.error_outline, size: 18),
            label: const Text('Uji Rute /salah'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.grey.shade800,
              side: BorderSide(color: Colors.grey.shade300),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahTugas,
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Tugas'),
      ),
    );
  }
}