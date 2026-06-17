import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/program_beasiswa_model.dart';

class ApiService {
  static const String baseUrl = "https://keuangan4e06.vps-poliban.my.id/api";

  // READ
  static Future<List<ProgramBeasiswa>> fetchBeasiswa() async {
    final response = await http.get(Uri.parse("$baseUrl/beasiswa-master"));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> list = data['data'];
      return list.map((item) => ProgramBeasiswa.fromJson(item)).toList();
    } else {
      throw Exception("Gagal memuat data beasiswa");
    }
  }

  // CREATE
  static Future<bool> createBeasiswa(ProgramBeasiswa beasiswa) async {
    final response = await http.post(
      Uri.parse("$baseUrl/beasiswa-master"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(beasiswa.toJson()),
    );
    return response.statusCode == 201;
  }

  // UPDATE
  static Future<bool> updateBeasiswa(ProgramBeasiswa beasiswa) async {
    final id = beasiswa.idBeasiswa; // ambil langsung dari model
    if (id == 0) {
      throw Exception("ID beasiswa tidak tersedia");
    }

    final response = await http.put(
      Uri.parse("$baseUrl/beasiswa-master/$id"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(beasiswa.toJson()), // kirim sesuai JSON API
    );

    print("Update status: ${response.statusCode}");
    print("Update body: ${response.body}");

    return response.statusCode == 200;
  }

  // DELETE
  static Future<bool> deleteBeasiswa(int id) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/beasiswa-master/$id"),
    );
    return response.statusCode == 200;
  }
}
