import 'package:flutter/material.dart';

import '../models/catatan.dart';
import '../services/catatan_api.dart';

/// Dipakai untuk tambah (catatan == null) dan edit (catatan != null).
class FormCatatanPage extends StatefulWidget {
  const FormCatatanPage({super.key, this.catatan});
  final Catatan? catatan;

  @override
  State<FormCatatanPage> createState() => _FormCatatanPageState();
}

class _FormCatatanPageState extends State<FormCatatanPage> {
  final _api = CatatanApi();
  final _judul = TextEditingController();
  final _isi = TextEditingController();
  DateTime? _tanggal;
  String? _kategori;
  bool _loading = false;

  bool get _modeEdit => widget.catatan != null;

  @override
  void initState() {
    super.initState();
    final c = widget.catatan;
    if (c != null) {
      // Form edit terisi data sebelumnya
      _judul.text = c.judul;
      _isi.text = c.isi;
      _tanggal = DateTime.parse(c.tanggal);
      _kategori = c.kategori;
    }
  }

  @override
  void dispose() {
    _judul.dispose();
    _isi.dispose();
    super.dispose();
  }

  String _format(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggal ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (hasil != null) setState(() => _tanggal = hasil);
  }

  Future<void> _simpan() async {
    final messenger = ScaffoldMessenger.of(context);

    // Semua input wajib diisi
    if (_judul.text.trim().isEmpty ||
        _isi.text.trim().isEmpty ||
        _tanggal == null ||
        _kategori == null) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Semua input wajib diisi')),
      );
      return;
    }

    final data = {
      'judul': _judul.text.trim(),
      'isi': _isi.text.trim(),
      'tanggal': _format(_tanggal!),
      'kategori': _kategori!,
    };

    setState(() => _loading = true);
    final navigator = Navigator.of(context);
    try {
      if (_modeEdit) {
        await _api.ubah(widget.catatan!.id, data); // HTTP PUT
      } else {
        await _api.tambah(data); // HTTP POST
      }
      messenger.showSnackBar(SnackBar(
        content: Text(_modeEdit
            ? 'Catatan berhasil diperbarui'
            : 'Catatan berhasil disimpan'),
      ));
      navigator.pop(true);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Gagal menyimpan: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_modeEdit ? 'Edit Catatan' : 'Tambah Catatan')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _judul,
            maxLength: 100,
            decoration: const InputDecoration(
              labelText: 'Judul',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _isi,
            maxLines: 5,
            keyboardType: TextInputType.multiline,
            decoration: const InputDecoration(
              labelText: 'Isi catatan',
              alignLabelWithHint: true,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _pilihTanggal,
            icon: const Icon(Icons.calendar_month),
            label: Text(
              _tanggal == null ? 'Pilih tanggal' : 'Tanggal: ${_format(_tanggal!)}',
            ),
          ),
          const SizedBox(height: 16),
          DropdownButton<String>(
            value: _kategori,
            isExpanded: true,
            hint: const Text('Pilih kategori'),
            items: kategoriList
                .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                .toList(),
            onChanged: (nilai) => setState(() => _kategori = nilai),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _loading ? null : _simpan,
            child: Text(_loading ? 'Menyimpan...' : 'Simpan'),
          ),
        ],
      ),
    );
  }
}
