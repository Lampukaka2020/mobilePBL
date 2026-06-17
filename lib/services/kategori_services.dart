import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/kategori_model.dart';

class KategoriService {
  final String baseUrl = "https://keuangan4e06.vps-poliban.my.id/api";

  final Map<String, String> headers = {
    // Hapus Authorization jika API tidak butuh token
    "Authorization": "Bearer YOUR_TOKEN_HERE",
    "Content-Type": "application/json",
  };

  // GET: Ambil semua kategori UKT
  Future<List<KategoriUKTModel>> getKategoriUKT({
    required String token,
    int? idProdi,
  }) async {
    String url = "$baseUrl/kategori-ukt";
    if (idProdi != null) {
      url = "$baseUrl/kategori-ukt/prodi/$idProdi"; // pakai path parameter
    }

    final response = await http.get(
      Uri.parse(url),
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List data = decoded["data"]; // ambil list dari key "data"
      return data.map((e) => KategoriUKTModel.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data kategori UKT: ${response.body}");
    }
  }

  // POST: Tambah kategori UKT
  Future<void> addKategoriUKT(KategoriUKTModel kategori, String token) async {
    final response = await http.post(
      Uri.parse("$baseUrl/kategori-ukt"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: json.encode(kategori.toJson()),
    );
    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception("Gagal menambah kategori: ${response.body}");
    }
  }

  // PUT: Update kategori UKT
  Future<void> updateKategoriUKT(String id, KategoriUKTModel kategori) async {
    final response = await http.put(
      Uri.parse("$baseUrl/kategori-ukt/$id"),
      headers: headers,
      body: json.encode(kategori.toJson()), // panggil toJson dari model
    );
    if (response.statusCode != 200) {
      throw Exception("Gagal update kategori: ${response.body}");
    }
  }

  // DELETE: Hapus kategori UKT
  Future<void> deleteKategoriUKT(String id) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/kategori-ukt/$id"),
      headers: headers,
    );
    if (response.statusCode != 200) {
      throw Exception("Gagal hapus kategori: ${response.body}");
    }
  }
}
