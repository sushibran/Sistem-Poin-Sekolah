import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/student_model.dart';
import 'auth_service.dart';

class StudentService {
  final _authService = AuthService();

  Future<Map<String, String>> _headers() async {
    final token = await _authService.getToken();
    return {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
  }

  Future<List<StudentModel>> getAll() async {
    final res = await http.get(
      Uri.parse(ApiConfig.students),
      headers: await _headers(),
    );
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((e) => StudentModel.fromJson(e)).toList();
    }
    throw Exception('Gagal memuat data siswa');
  }

  Future<bool> create(Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse(ApiConfig.students),
      headers: await _headers(),
      body: jsonEncode(body),
    );
    return res.statusCode == 201;
  }

  Future<bool> update(int id, Map<String, dynamic> body) async {
    final res = await http.put(
      Uri.parse('${ApiConfig.students}/$id'),
      headers: await _headers(),
      body: jsonEncode(body),
    );
    return res.statusCode == 200;
  }

  Future<bool> delete(int id) async {
    final res = await http.delete(
      Uri.parse('${ApiConfig.students}/$id'),
      headers: await _headers(),
    );
    return res.statusCode == 200;
  }
}
