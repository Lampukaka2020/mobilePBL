import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/jurusan_model.dart';

class AkademikService {
  final String baseUrl = "http://admin4e06.vps-poliban.my.id/api/akademik";

  Future<List<JurusanModel>> getJurusan(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/jurusan"),
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => JurusanModel.fromJson(e)).toList();
    } else {
      print("Error ${response.statusCode}: ${response.body}");
      throw Exception("Gagal mengambil data jurusan: ${response.body}");
    }
  }
}
