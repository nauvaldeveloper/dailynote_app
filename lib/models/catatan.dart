const kategoriList = ['Kuliah', 'Tugas', 'Pribadi', 'Lainnya'];

class Catatan {
  final int id;
  final String judul;
  final String isi;
  final String tanggal;
  final String kategori;
  final String? createdAt;
  final String? updatedAt;

  const Catatan({
    required this.id,
    required this.judul,
    required this.isi,
    required this.tanggal,
    required this.kategori,
    this.createdAt,
    this.updatedAt,
  });

  factory Catatan.fromJson(Map<String, dynamic> json) {
    return Catatan(
      id: json['id'] as int,
      judul: json['judul'] as String,
      isi: json['isi'] as String,
      tanggal: json['tanggal'] as String,
      kategori: json['kategori'] as String,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }
}
