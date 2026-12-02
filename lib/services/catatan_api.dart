import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/catatan.dart';

class ApiException implements Exception {
  const ApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

class CatatanApi {
  // GANTI dengan domain Vercel milikmu (harus HTTPS)
  static const String baseUrl = 'https://dailynote-api-ta.vercel.app/api';

  static const _timeout = Duration(seconds: 15);
  static const _headers = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  Uri _url([int? id]) =>
      Uri.parse(id == null ? '$baseUrl/catatan' : '$baseUrl/catatan/$id');

  // GET /api/catatan
  Future<List<Catatan>> getAll() async {
    final res = await _kirim(() => http.get(_url(), headers: _headers));
    _cek(res, 200);
    final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
    final data = body['data'] as List<dynamic>;
    return data
        .map((item) => Catatan.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  // GET /api/catatan/{id}
  Future<Catatan> getById(int id) async {
    final res = await _kirim(() => http.get(_url(id), headers: _headers));
    _cek(res, 200);
    final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
    return Catatan.fromJson(body['data'] as Map<String, dynamic>);
  }

  // POST /api/catatan
  Future<void> tambah(Map<String, String> data) async {
    final res = await _kirim(
      () => http.post(_url(), headers: _headers, body: jsonEncode(data)),
    );
    _cek(res, 201);
  }

  // PUT /api/catatan/{id}
  Future<void> ubah(int id, Map<String, String> data) async {
    final res = await _kirim(
      () => http.put(_url(id), headers: _headers, body: jsonEncode(data)),
    );
    _cek(res, 200);
  }

  // DELETE /api/catatan/{id}
  Future<void> hapus(int id) async {
    final res = await _kirim(() => http.delete(_url(id), headers: _headers));
    _cek(res, 204);
  }

  Future<http.Response> _kirim(Future<http.Response> Function() request) async {
    try {
      return await request().timeout(_timeout);
    } on TimeoutException {
      throw const ApiException('Waktu koneksi habis. Periksa internet Anda.');
    } on http.ClientException {
      throw const ApiException(
          'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
    }
  }

  void _cek(http.Response res, int expected) {
    if (res.statusCode == expected) return;
    if (res.statusCode == 404) {
      throw const ApiException('Catatan tidak ditemukan (404).');
    }
    if (res.statusCode == 422) {
      throw const ApiException('Data tidak valid (422). Periksa kembali input.');
    }
    throw ApiException('Server mengembalikan status ${res.statusCode}.');
  }
}
