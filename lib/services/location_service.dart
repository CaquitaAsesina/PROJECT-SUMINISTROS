import 'package:drift/drift.dart';
import '../core/config/app_config.dart';
import '../core/database/app_database.dart';
import '../models/location_record_model.dart';
import '../repositories/location_repository.dart';
import '../utils/location_code_generator.dart';

/// Capa de servicio para Ubicaciones.
/// Encapsula la generacion de codigos de ubicacion y las reglas de negocio
/// del CRUD de productos dentro de una posicion.
class LocationService {
  final LocationRepository _repository;

  LocationService(this._repository);

  /// Genera el codigo visible (con espacios) de una ubicacion.
  String buildDisplayCode({
    required int pasillo,
    required int bahia,
    required int nivel,
    required int posicion,
  }) {
    return LocationCodeGenerator.build(
      prefix: AppConfig.locationPrefix,
      pasillo: pasillo,
      bahia: bahia,
      nivel: nivel,
      posicion: posicion,
    );
  }

  /// Genera la clave interna (sin espacios) usada para guardar en BD.
  String buildKey({
    required int pasillo,
    required int bahia,
    required int nivel,
    required int posicion,
  }) {
    return LocationCodeGenerator.buildKey(
      prefix: AppConfig.locationPrefix,
      pasillo: pasillo,
      bahia: bahia,
      nivel: nivel,
      posicion: posicion,
    );
  }

  Future<List<LocationRecordModel>> getRecordsForLocation(String locationCode) {
    return _repository.getByLocation(locationCode);
  }

  Future<List<LocationRecordModel>> filterRecords({
    required String locationCode,
    int? productId,
    DateTime? date,
  }) {
    return _repository.filter(
      locationCode: locationCode,
      productId: productId,
      date: date,
    );
  }

  Future<List<LocationRecordModel>> getProductHistory({
    required String locationCode,
    required int productId,
  }) {
    return _repository.getHistoryByProduct(
      locationCode: locationCode,
      productId: productId,
    );
  }

  /// Crea un nuevo registro de producto en una ubicacion.
  /// Valida que los valores numericos sean coherentes antes de guardar.
  Future<void> createRecord({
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
    _validateCantidades(
      stockTotal: stockTotal,
      cantidadCajas: cantidadCajas,
      unidadPorCaja: unidadPorCaja,
      unidadesSueltas: unidadesSueltas,
    );

    await _repository.create(LocationRecordsCompanion.insert(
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
    ));
  }

  Future<void> updateRecord({
    required int id,
    required int productId,
    required int stockTotal,
    required int cantidadCajas,
    required int unidadPorCaja,
    required int unidadesSueltas,
  }) async {
    _validateCantidades(
      stockTotal: stockTotal,
      cantidadCajas: cantidadCajas,
      unidadPorCaja: unidadPorCaja,
      unidadesSueltas: unidadesSueltas,
    );

    await _repository.update(
      id,
      LocationRecordsCompanion(
        productId: Value(productId),
        stockTotal: Value(stockTotal),
        cantidadCajas: Value(cantidadCajas),
        unidadPorCaja: Value(unidadPorCaja),
        unidadesSueltas: Value(unidadesSueltas),
      ),
    );
  }

  Future<void> deleteRecord(int id) => _repository.delete(id);

  void _validateCantidades({
    required int stockTotal,
    required int cantidadCajas,
    required int unidadPorCaja,
    required int unidadesSueltas,
  }) {
    if (stockTotal < 0 ||
        cantidadCajas < 0 ||
        unidadPorCaja < 0 ||
        unidadesSueltas < 0) {
      throw ArgumentError('Las cantidades no pueden ser negativas');
    }
  }
}
