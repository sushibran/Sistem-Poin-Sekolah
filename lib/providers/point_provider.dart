import 'package:flutter/material.dart';
import '../models/point_model.dart';
import '../services/point_service.dart';

enum DataState { idle, loading, loaded, error }

class PointProvider extends ChangeNotifier {
  final _service = PointService();

  DataState _state = DataState.idle;
  List<PointModel> _points = [];
  List<PointModel> _filtered = [];
  String _errorMessage = '';
  String _searchQuery = '';

  DataState get state => _state;
  List<PointModel> get points => _filtered;
  String get errorMessage => _errorMessage;

  List<Map<String, dynamic>> get rekapPerSiswa {
    final Map<String, Map<String, dynamic>> map = {};

    for (final p in _points) {
      final nama = p.studentName;
      if (!map.containsKey(nama)) {
        map[nama] = {
          'student_name': nama,
          'total_poin': 0.0,
          'jumlah_catatan': 0,
          'jumlah_prestasi': 0, // score > 0
          'jumlah_pelanggaran': 0, // score < 0
        };
      }
      map[nama]!['total_poin'] = (map[nama]!['total_poin'] as double) + p.score;
      map[nama]!['jumlah_catatan'] = (map[nama]!['jumlah_catatan'] as int) + 1;
      if (p.isPositif) {
        map[nama]!['jumlah_prestasi'] =
            (map[nama]!['jumlah_prestasi'] as int) + 1;
      } else {
        map[nama]!['jumlah_pelanggaran'] =
            (map[nama]!['jumlah_pelanggaran'] as int) + 1;
      }
    }

    final list = map.values.toList();
    // Urutkan: poin terkecil di atas (paling banyak pelanggaran)
    list.sort(
      (a, b) =>
          (a['total_poin'] as double).compareTo(b['total_poin'] as double),
    );
    return list;
  }

  Future<void> fetchAll() async {
    _state = DataState.loading;
    notifyListeners();

    try {
      _points = await _service.getAll();
      _applyFilter();
      _state = DataState.loaded;
    } catch (e) {
      _state = DataState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (_searchQuery.isEmpty) {
      _filtered = List.from(_points);
    } else {
      _filtered = _points
          .where(
            (p) =>
                p.studentName.toLowerCase().contains(_searchQuery) ||
                p.chapter.toLowerCase().contains(_searchQuery) ||
                p.teacherName.toLowerCase().contains(_searchQuery) ||
                p.type.toLowerCase().contains(_searchQuery) ||
                p.pointDate.contains(_searchQuery),
          )
          .toList();
    }
  }
}
