import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/dashboard_model.dart';

class ApiService {
  static Future<DashboardModel> fetchDashboard() async {
    final response = await http.get(Uri.parse("https://keuangan4e06.vps-poliban.my.id/api/dashboard"));
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return DashboardModel.fromJson(jsonData);
    } else {
      throw Exception("Gagal mengambil data dashboard");
    }
  }
}
