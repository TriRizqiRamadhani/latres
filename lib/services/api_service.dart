import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo.dart';

class ApiService {
  static const String baseUrl = 'https://www.amiiboapi.com/api';

  Future<List<Amiibo>> getAllAmiibo() async {
    final url = Uri.parse('$baseUrl/amiibo');
    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final List list = data['amiibo'] ?? [];
      return list.map((e) => Amiibo.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data: ${res.statusCode}');
    }
  }

  Future<Amiibo> getByHead(String head) async {
    final url = Uri.parse('$baseUrl/amiibo/?head=$head');
    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final List list = data['amiibo'] ?? [];
      if (list.isNotEmpty) {
        return Amiibo.fromJson(list.first);
      }
      throw Exception('Data tidak ditemukan');
    } else {
      throw Exception('Gagal mengambil detail');
    }
  }
}
