import 'package:flutter/foundation.dart';
import '../models/daily_record_model.dart';
import '../services/daily_record_service.dart';

/// Controller de Registros diarios.
class DailyRecordController extends ChangeNotifier {
  final DailyRecordService _service;

  DailyRecordController(this._service) {
    refresh();
    loadSourceLocations();
  }

  List<DailyRecordModel> _records = [];
  List<String> _sourceLocations = [];
  bool _isLoading = false;
  String? _error;

  String? _filterArea;
  DateTime? _filterDate;

  List<DailyRecordModel> get records => _records;
  List<String> get sourceLocations => _sourceLocations;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get filterArea => _filterArea;
  DateTime? get filterDate => _filterDate;

  Future<void> refresh() async {
    _isLoading = true;
    notifyListeners();
    try {
      _records = await _service.getAll(date: _filterDate, area: _filterArea);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadSourceLocations() async {
    try {
      _sourceLocations = await _service.getAvailableSourceLocations();
    } catch (e) {
      _error = e.toString();
    }
    notifyListeners();
  }

  Future<void> applyFilters({String? area, DateTime? date}) async {
    _filterArea = area;
    _filterDate = date;
    await refresh();
  }

  Future<void> clearFilters() async {
    _filterArea = null;
    _filterDate = null;
    await refresh();
  }

  Future<bool> createRecord({
    required String nombre,
    required String area,
    required int cantidadProductos,
    String? sourceLocation,
    required List<int> productIds,
  }) async {
    try {
      await _service.createDailyRecord(
        nombre: nombre,
        area: area,
        cantidadProductos: cantidadProductos,
        sourceLocation: sourceLocation,
        productIds: productIds,
      );
      await refresh();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateRecord({
    required int id,
    required String nombre,
    required String area,
    required int cantidadProductos,
    String? sourceLocation,
    required List<int> productIds,
  }) async {
    try {
      await _service.updateDailyRecord(
        id: id,
        nombre: nombre,
        area: area,
        cantidadProductos: cantidadProductos,
        sourceLocation: sourceLocation,
        productIds: productIds,
      );
      await refresh();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<String?> exportRecords(List<DailyRecordModel> records) async {
    try {
      final path = await _service.exportRecords(records);
      _error = null;
      notifyListeners();
      return path;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  Future<void> openExportedFile(String filePath) {
    return _service.openExportedFile(filePath);
  }

  Future<void> deleteRecord(int id) async {
    try {
      await _service.deleteDailyRecord(id);
      await refresh();
      _error = null;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }
}
