import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/point_model.dart';
import 'auth_service.dart';

class PointService {
  final _authService = AuthService();

  Future<Map<String, String>> _headers() async {
    final token = await _authService.getToken();
    return {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
  }

  Future<List<PointModel>> getAll() async {
    final res = await http.get(
      Uri.parse(ApiConfig.points),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      final decoded = jsonDecode(res.body);

      // Handle jika response dibungkus object {data: [...]}
      List<dynamic> data;
      if (decoded is List) {
        data = decoded;
      } else if (decoded is Map && decoded.containsKey('data')) {
        data = decoded['data'] as List;
      } else {
        throw Exception('Format response tidak dikenali');
      }

      return data
          .map((e) => PointModel.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    throw Exception('Gagal memuat data poin: ${res.statusCode}');
  }
}
