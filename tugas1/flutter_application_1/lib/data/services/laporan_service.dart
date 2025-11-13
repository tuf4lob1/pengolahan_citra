import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/data/models/laporan_model.dart';

class LaporanService {
  final String baseUrl = 'https://66fce6a59aa4891f2a24a7d2.mockapi.io/laporan';

  Future<List<LaporanModel>> fetchLaporan() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => LaporanModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil data laporan');
    }
  }
}
