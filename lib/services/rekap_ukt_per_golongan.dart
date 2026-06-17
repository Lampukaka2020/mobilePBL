import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<Map<String, dynamic>>> fetchRekapUKT() async {
  try {
    final response = await http.get(
      Uri.parse("https://keuangan4e06.vps-poliban.my.id/api/dashboard"),
      headers: {"Accept": "application/json"},
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final rekapList = jsonData["data"]["rekap_ukt_per_golongan"];
      return List<Map<String, dynamic>>.from(rekapList);
    } else {
      throw Exception("Error ${response.statusCode}: ${response.reasonPhrase}");
    }
  } catch (e) {
    throw Exception("Gagal koneksi ke server: $e");
  }
}

Future<void> updateRekap(int id, int jumlah, int total) async {
  try {
    final response = await http.put(
      Uri.parse("https://keuangan4e06.vps-poliban.my.id/api/rekap-ukt/$id"),
      headers: {"Content-Type": "application/json"},
      body: json.encode({"jumlah_mahasiswa": jumlah, "total_ukt": total}),
    );

    if (response.statusCode != 200) {
      throw Exception("Error ${response.statusCode}: ${response.reasonPhrase}");
    }
  } catch (e) {
    throw Exception("Gagal update data: $e");
  }
}

Future<void> deleteRekap(int id) async {
  try {
    final response = await http.delete(
      Uri.parse("https://keuangan4e06.vps-poliban.my.id/api/rekap-ukt/$id"),
      headers: {"Accept": "application/json"},
    );

    if (response.statusCode != 200) {
      throw Exception("Error ${response.statusCode}: ${response.reasonPhrase}");
    }
  } catch (e) {
    throw Exception("Gagal hapus data: $e");
  }
}
