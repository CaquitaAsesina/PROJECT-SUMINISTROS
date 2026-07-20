import 'package:drift/drift.dart';
import '../core/database/app_database.dart';
import '../models/location_record_model.dart';
import '../models/product_model.dart';

/// Repositorio de registros de producto por ubicacion.
/// Unica capa que conoce Drift/SQLite para la tabla LocationRecords.
class LocationRepository {
  final AppDatabase db;

  LocationRepository(this.db);

  LocationRecordModel _toModel(LocationRecord row, Product product) {
    return LocationRecordModel(
      id: row.id,
      locationCode: row.locationCode,
      pasillo: row.pasillo,
      bahia: row.bahia,
      nivel: row.nivel,
      posicion: row.posicion,
      product: ProductModel(
        id: product.id,
        name: product.name,
        createdAt: product.createdAt,
      ),
      stockTotal: row.stockTotal,
      cantidadCajas: row.cantidadCajas,
      unidadPorCaja: row.unidadPorCaja,
      unidadesSueltas: row.unidadesSueltas,
      fecha: row.fecha,
    );
  }

  /// Obtiene todos los registros de UNA ubicacion especifica,
  /// ordenados por fecha descendente (mas reciente primero).
  Future<List<LocationRecordModel>> getByLocation(String locationCode) async {
    final query = db.select(db.locationRecords).join([
      innerJoin(
          db.products, db.products.id.equalsExp(db.locationRecords.productId)),
    ])
      ..where(db.locationRecords.locationCode.equals(locationCode))
      ..orderBy([OrderingTerm.desc(db.locationRecords.fecha)]);

    final rows = await query.get();
    return rows
        .map((row) => _toModel(
              row.readTable(db.locationRecords),
              row.readTable(db.products),
            ))
        .toList();
  }

  /// Filtra los registros de una ubicacion por producto y/o fecha.
  /// Ambos filtros son opcionales y combinables.
  Future<List<LocationRecordModel>> filter({
    required String locationCode,
    int? productId,
    DateTime? date,
  }) async {
    final query = db.select(db.locationRecords).join([
      innerJoin(
          db.products, db.products.id.equalsExp(db.locationRecords.productId)),
    ])
      ..where(db.locationRecords.locationCode.equals(locationCode));

    if (productId != null) {
      query.where(db.locationRecords.productId.equals(productId));
    }
    if (date != null) {
      final start = DateTime(date.year, date.month, date.day);
      final end = start.add(const Duration(days: 1));
      query.where(db.locationRecords.fecha.isBiggerOrEqualValue(start) &
          db.locationRecords.fecha.isSmallerThanValue(end));
    }
    query.orderBy([OrderingTerm.desc(db.locationRecords.fecha)]);

    final rows = await query.get();
    return rows
        .map((row) => _toModel(
              row.readTable(db.locationRecords),
              row.readTable(db.products),
            ))
        .toList();
  }

  /// Historial completo de un producto especifico dentro de una ubicacion,
  /// ordenado por fecha.
  Future<List<LocationRecordModel>> getHistoryByProduct({
    required String locationCode,
    required int productId,
  }) async {
    return filter(locationCode: locationCode, productId: productId);
  }

  Future<int> create(LocationRecordsCompanion entry) {
    return db.into(db.locationRecords).insert(entry);
  }

  Future<bool> update(int id, LocationRecordsCompanion entry) async {
    final result = await (db.update(db.locationRecords)
          ..where((t) => t.id.equals(id)))
        .write(entry);
    return result > 0;
  }

  Future<void> delete(int id) async {
    await (db.delete(db.locationRecords)..where((t) => t.id.equals(id))).go();
  }
}
