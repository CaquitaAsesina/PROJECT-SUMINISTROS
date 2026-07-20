import 'package:flutter/foundation.dart';
import '../models/location_record_model.dart';
import '../services/location_service.dart';

/// Controller de Ubicaciones. Maneja el estado de los registros
/// de UNA ubicacion especifica (la que el usuario esta viendo).
class LocationController extends ChangeNotifier {
  final LocationService _service;

  LocationController(this._service);

  List<LocationRecordModel> _records = [];
  bool _isLoading = false;
  String? _error;

  // Filtros activos
  int? _filterProductId;
  DateTime? _filterDate;

  List<LocationRecordModel> get records => _records;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int? get filterProductId => _filterProductId;
  DateTime? get filterDate => _filterDate;

  String buildDisplayCode({
    required int pasillo,
    required int bahia,
    required int nivel,
    required int posicion,
  }) =>
      _service.buildDisplayCode(
          pasillo: pasillo, bahia: bahia, nivel: nivel, posicion: posicion);

  String buildKey({
    required int pasillo,
    required int bahia,
    required int nivel,
    required int posicion,
  }) =>
      _service.buildKey(
          pasillo: pasillo, bahia: bahia, nivel: nivel, posicion: posicion);

  Future<void> loadLocation(String locationCode) async {
    _isLoading = true;
    notifyListeners();
    try {
      _records = await _service.filterRecords(
        locationCode: locationCode,
        productId: _filterProductId,
        date: _filterDate,
      );
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> applyFilters({
    required String locationCode,
    int? productId,
    DateTime? date,
  }) async {
    _filterProductId = productId;
    _filterDate = date;
    await loadLocation(locationCode);
  }

  Future<void> clearFilters(String locationCode) async {
    _filterProductId = null;
    _filterDate = null;
    await loadLocation(locationCode);
  }

  Future<List<LocationRecordModel>> getProductHistory({
    required String locationCode,
    required int productId,
  }) {
    return _service.getProductHistory(
        locationCode: locationCode, productId: productId);
  }

  Future<bool> createRecord({
    required String locationCode,
    required int pasillo,
    required int bahia,
    required int nivel,
    required int posicion,
    required int productId,
    required int stockTotal,
    required int cantidadCajas,
    required int unidadPorCaja,
    required int unidadesSueltas,
  }) async {
    try {
      await _service.createRecord(
        locationCode: locationCode,
        pasillo: pasillo,
        bahia: bahia,
        nivel: nivel,
        posicion: posicion,
        productId: productId,
        stockTotal: stockTotal,
        cantidadCajas: cantidadCajas,
        unidadPorCaja: unidadPorCaja,
        unidadesSueltas: unidadesSueltas,
      );
      await loadLocation(locationCode);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateRecord({
    required String locationCode,
    required int id,
    required int productId,
    required int stockTotal,
    required int cantidadCajas,
    required int unidadPorCaja,
    required int unidadesSueltas,
  }) async {
    try {
      await _service.updateRecord(
        id: id,
        productId: productId,
        stockTotal: stockTotal,
        cantidadCajas: cantidadCajas,
        unidadPorCaja: unidadPorCaja,
        unidadesSueltas: unidadesSueltas,
      );
      await loadLocation(locationCode);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> deleteRecord(String locationCode, int id) async {
    await _service.deleteRecord(id);
    await loadLocation(locationCode);
  }
}
