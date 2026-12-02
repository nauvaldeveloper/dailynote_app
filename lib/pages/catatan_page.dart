import 'package:flutter/material.dart';

import '../models/catatan.dart';
import '../services/catatan_api.dart';
import 'detail_page.dart';
import 'form_catatan_page.dart';

class CatatanPage extends StatefulWidget {
  const CatatanPage({super.key});

  @override
  State<CatatanPage> createState() => _CatatanPageState();
}

class _CatatanPageState extends State<CatatanPage> {
  final _api = CatatanApi();
  late Future<List<Catatan>> _future = _api.getAll();

  void _muatUlang() => setState(() => _future = _api.getAll());

  Future<void> _bukaDetail(Catatan catatan) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailPage(id: catatan.id)),
    );
    if (!mounted) return;
    _muatUlang();
  }

  Future<void> _tambah() async {
    final tersimpan = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const FormCatatanPage()),
    );
    if (!mounted) return;
    if (tersimpan == true) _muatUlang();
  }

  IconData _ikon(String kategori) {
    switch (kategori) {
      case 'Kuliah':
        return Icons.school;
      case 'Tugas':
        return Icons.assignment;
      case 'Pribadi':
        return Icons.person;
      default:
        return Icons.notes;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Catatan>>(
        future: _future,
        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error / koneksi terputus
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off, size: 56, color: Colors.grey),
                    const SizedBox(height: 12),
                    Text('${snapshot.error}', textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _muatUlang,
                      child: const Text('Coba lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Data kosong
          final daftar = snapshot.data ?? [];
          if (daftar.isEmpty) {
            return const Center(child: Text('Belum ada catatan.'));
          }

          // Daftar catatan
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
            itemCount: daftar.length,
            itemBuilder: (context, index) {
              final c = daftar[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(child: Icon(_ikon(c.kategori))),
                  title: Text(
                    c.judul,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.isi, maxLines: 2, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text('${c.tanggal} • ${c.kategori}'),
                    ],
                  ),
                  isThreeLine: true,
                  onTap: () => _bukaDetail(c),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Tambah catatan',
        onPressed: _tambah,
        child: const Icon(Icons.add),
      ),
    );
  }
}
