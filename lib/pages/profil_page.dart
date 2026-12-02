import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 44,
                  backgroundColor: warna.primaryContainer,
                  child: Icon(Icons.person, size: 48, color: warna.primary),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Nauval Rafi Adelia Putra',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                const _Baris(label: 'NIM', nilai: '707012400071'),
                const _Baris(label: 'Kelas', nilai: 'D4 SIKC 48-05'),
                const _Baris(
                  label: 'Prodi',
                  nilai: 'D4 Sistem Informasi Kota Cerdas',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Baris extends StatelessWidget {
  const _Baris({required this.label, required this.nilai});
  final String label;
  final String nilai;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 60, child: Text(label)),
          const Text(': '),
          Expanded(child: Text(nilai)),
        ],
      ),
    );
  }
}
