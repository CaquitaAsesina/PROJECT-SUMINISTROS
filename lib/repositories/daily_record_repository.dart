import 'package:drift/drift.dart';
import '../core/config/app_config.dart';
import '../core/database/app_database.dart';
import '../models/daily_record_model.dart';
import '../models/product_model.dart';
import '../utils/location_code_generator.dart';

/// Repositorio de Registros diarios (Modulo 2).
/// Maneja la tabla DailyRecords y su relacion muchos-a-muchos con productos.
class DailyRecordRepository {
  final AppDatabase db;

  DailyRecordRepository(this.db);

  /// Crea un registro diario junto con sus productos seleccionados,
  /// dentro de una transaccion para garantizar consistencia.
  Future<int> create({
    required String nombre,
    required String area,
    required int cantidadProductos,
    String? sourceLocation,
    required List<int> productIds,
  }) async {
    return db.transaction(() async {
      final id = await db.into(db.dailyRecords).insert(
            DailyRecordsCompanion.insert(
              nombre: nombre,
              area: area,
              cantidadProductos: Value(cantidadProductos),
              sourceLocation: Value(sourceLocation),
            ),
          );
      for (final productId in productIds) {
        await db.into(db.dailyRecordProducts).insert(
              DailyRecordProductsCompanion.insert(
                dailyRecordId: id,
                productId: productId,
              ),
            );
      }
      return id;
    });
  }

  Future<List<ProductModel>> _productsFor(int dailyRecordId) async {
    final query = db.select(db.dailyRecordProducts).join([
      innerJoin(db.products,
          db.products.id.equalsExp(db.dailyRecordProducts.productId)),
    ])
      ..where(db.dailyRecordProducts.dailyRecordId.equals(dailyRecordId));
    final rows = await query.get();
    return rows.map((row) {
      final p = row.readTable(db.products);
      return ProductModel(id: p.id, name: p.name, createdAt: p.createdAt);
    }).toList();
  }

  Future<void> update({
    required int id,
    required String nombre,
    required String area,
    required int cantidadProductos,
    String? sourceLocation,
    required List<int> productIds,
  }) async {
    return db.transaction(() async {
      await (db.update(db.dailyRecords)..where((t) => t.id.equals(id))).write(
        DailyRecordsCompanion(
          nombre: Value(nombre),
          area: Value(area),
          cantidadProductos: Value(cantidadProductos),
          sourceLocation: Value(sourceLocation),
        ),
      );

      await (db.delete(db.dailyRecordProducts)
            ..where((t) => t.dailyRecordId.equals(id)))
          .go();

      for (final productId in productIds) {
        await db.into(db.dailyRecordProducts).insert(
              DailyRecordProductsCompanion.insert(
                dailyRecordId: id,
                productId: productId,
              ),
            );
      }
    });
  }

  Future<List<String>> getAvailableSourceLocations() async {
    final configuredLocations = <String>{};
    for (var pasillo = 1; pasillo <= AppConfig.totalPasillos; pasillo++) {
      final bahias = AppConfig.bahiasPorPasillo(pasillo);
      for (final bahia in bahias) {
        for (var nivel = 1; nivel <= AppConfig.totalNiveles; nivel++) {
          for (var posicion = 1;
              posicion <= AppConfig.totalPosiciones;
              posicion++) {
            configuredLocations.add(
              LocationCodeGenerator.build(
                prefix: AppConfig.locationPrefix,
                pasillo: pasillo,
                bahia: bahia,
                nivel: nivel,
                posicion: posicion,
              ),
            );
          }
        }
      }
    }

    final rows = await db.select(db.locationRecords).get();
    for (final row in rows) {
      if (row.locationCode.isNotEmpty) {
        configuredLocations.add(row.locationCode);
      }
    }

    final locations = configuredLocations.toList()..sort();
    return locations;
  }

  /// Lista todos los registros diarios, con filtros opcionales
  /// por fecha y/o area, combinables entre si.
  Future<List<DailyRecordModel>> getAll({DateTime? date, String? area}) async {
    final query = db.select(db.dailyRecords);
    if (date != null) {
      final start = DateTime(date.year, date.month, date.day);
      final end = start.add(const Duration(days: 1));
      query.where((t) =>
          t.fecha.isBiggerOrEqualValue(start) &
          t.fecha.isSmallerThanValue(end));
    }
    if (area != null) {
      query.where((t) => t.area.equals(area));
    }
    query.orderBy([(t) => OrderingTerm.desc(t.fecha)]);

    final rows = await query.get();
    final result = <DailyRecordModel>[];
    for (final row in rows) {
      final productos = await _productsFor(row.id);
      result.add(DailyRecordModel(
        id: row.id,
        nombre: row.nombre,
        area: row.area,
        cantidadProductos: row.cantidadProductos,
        sourceLocation: row.sourceLocation,
        fecha: row.fecha,
        productos: productos,
      ));
    }
    return result;
  }

  Future<void> delete(int id) async {
    await (db.delete(db.dailyRecordProducts)
          ..where((t) => t.dailyRecordId.equals(id)))
        .go();
    await (db.delete(db.dailyRecords)..where((t) => t.id.equals(id))).go();
  }
}
