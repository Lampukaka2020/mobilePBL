import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/penerima_beasiswa_model.dart';

class PenerimaBeasiswaService {
  static const String baseUrl =
      "http://keuangan4e06.vps-poliban.my.id/api/beasiswa";

  // ✅ READ (Ambil semua data)
  static Future<List<PenerimaBeasiswa>> fetchData() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => PenerimaBeasiswa.fromJson(e)).toList();
    } else {
      throw Exception("Gagal memuat data");
    }
  }

  // ✅ CREATE (Tambah data baru)
  static Future<bool> createData(PenerimaBeasiswa mhs) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "nim": mhs.nim,
        "keterangan": mhs.keterangan,
        "id_beasiswa": mhs.beasiswa.idBeasiswa,
      }),
    );
    return response.statusCode == 201;
  }

  // ✅ UPDATE (Edit data berdasarkan id_beasiswa_mhs)
  static Future<bool> updateData(PenerimaBeasiswa mhs) async {
    final response = await http.put(
      Uri.parse("$baseUrl/${mhs.idBeasiswaMhs}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "nim": mhs.nim,
        "keterangan": mhs.keterangan,
        "id_beasiswa": mhs.beasiswa.idBeasiswa,
      }),
    );
    return response.statusCode == 200;
  }

  // ✅ DELETE (Hapus data berdasarkan id_beasiswa_mhs)
  static Future<bool> deleteData(int idBeasiswaMhs) async {
    final response = await http.delete(Uri.parse("$baseUrl/$idBeasiswaMhs"));
    return response.statusCode == 200;
  }
}
