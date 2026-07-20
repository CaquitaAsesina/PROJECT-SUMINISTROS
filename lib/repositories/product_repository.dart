import 'package:drift/drift.dart';
import '../core/database/app_database.dart';
import '../models/product_model.dart';

/// Repositorio de Productos: unica capa que conoce Drift/SQLite
/// para todo lo relacionado al catalogo de productos.
class ProductRepository {
  final AppDatabase db;

  ProductRepository(this.db);

  ProductModel _toModel(Product row) {
    return ProductModel(id: row.id, name: row.name, createdAt: row.createdAt);
  }

  Future<List<ProductModel>> getAll() async {
    final rows = await (db.select(db.products)
          ..orderBy([(t) => OrderingTerm(expression: t.name)]))
        .get();
    return rows.map(_toModel).toList();
  }

  Stream<List<ProductModel>> watchAll() {
    return (db.select(db.products)
          ..orderBy([(t) => OrderingTerm(expression: t.name)]))
        .watch()
        .map((rows) => rows.map(_toModel).toList());
  }

  Future<ProductModel> create(String name) async {
    final id = await db.into(db.products).insert(
          ProductsCompanion.insert(name: name),
        );
    final row = await (db.select(db.products)..where((t) => t.id.equals(id)))
        .getSingle();
    return _toModel(row);
  }

  Future<void> syncConfiguredProducts(List<String> configuredNames) async {
    final existingRows = await (db.select(db.products)).get();
    final configuredSet = configuredNames.toSet();

    for (final row in existingRows) {
      if (!configuredSet.contains(row.name)) {
        final hasLocationReferences = await (db.select(db.locationRecords)
              ..where((t) => t.productId.equals(row.id)))
            .getSingleOrNull();
        final hasDailyRecordReferences =
            await (db.select(db.dailyRecordProducts)
                  ..where((t) => t.productId.equals(row.id)))
                .getSingleOrNull();

        if (hasLocationReferences == null && hasDailyRecordReferences == null) {
          await (db.delete(db.products)..where((t) => t.id.equals(row.id)))
              .go();
        }
      }
    }

    final existingNames =
        (await (db.select(db.products)).get()).map((row) => row.name).toSet();

    for (final name in configuredNames) {
      if (!existingNames.contains(name)) {
        await create(name);
        existingNames.add(name);
      }
    }
  }

  Future<void> delete(int id) async {
    await (db.delete(db.products)..where((t) => t.id.equals(id))).go();
  }
}
