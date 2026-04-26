import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../services/student_service.dart';

enum DataState { idle, loading, loaded, error }

class StudentProvider extends ChangeNotifier {
  final _service = StudentService();

  DataState _state = DataState.idle;
  List<StudentModel> _students = [];
  List<StudentModel> _filtered = [];
  String _errorMessage = '';
  String _searchQuery = '';

  DataState get state => _state;
  List<StudentModel> get students => _filtered;
  String get errorMessage => _errorMessage;

  Future<void> fetchAll() async {
    _state = DataState.loading;
    notifyListeners();

    try {
      _students = await _service.getAll();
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
      _filtered = List.from(_students);
    } else {
      _filtered = _students
          .where(
            (s) =>
                s.name.toLowerCase().contains(_searchQuery) ||
                s.nis.contains(_searchQuery),
          )
          .toList();
    }
  }

  Future<bool> delete(int id) async {
    final ok = await _service.delete(id);
    if (ok) await fetchAll();
    return ok;
  }
}
