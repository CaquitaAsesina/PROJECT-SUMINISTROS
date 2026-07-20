import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suministros_app/core/database/app_database.dart';
import 'package:suministros_app/repositories/daily_record_repository.dart';

void main() {
  late AppDatabase db;
  late DailyRecordRepository repository;

  setUp(() async {
    db = AppDatabase.forTesting(
      drift.DatabaseConnection.fromExecutor(NativeDatabase.memory()),
    );
    repository = DailyRecordRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('devuelve la lista completa de ubicaciones del almacén para el dropdown',
      () async {
    final locations = await repository.getAvailableSourceLocations();

    expect(locations, contains('SUM 01 002 01 01'));
    expect(locations, contains('SUM 02 012 04 02'));
    expect(locations.length, greaterThan(100));
  });

  test('borra el registro diario y sus productos asociados', () async {
    final productId = await db.into(db.products).insert(
          ProductsCompanion.insert(name: 'Producto prueba'),
        );

    final recordId = await repository.create(
      nombre: 'Registro prueba',
      area: 'Recepcion',
      cantidadProductos: 7,
      sourceLocation: 'SUM 01 002 01 01',
      productIds: [productId],
    );

    await repository.delete(recordId);

    final records = await db.select(db.dailyRecords).get();
    final relatedProducts = await db.select(db.dailyRecordProducts).get();

    expect(records, isEmpty);
    expect(relatedProducts, isEmpty);
  });

  test('actualiza la cantidad de productos en un registro diario', () async {
    final productId = await db.into(db.products).insert(
          ProductsCompanion.insert(name: 'Producto prueba'),
        );

    final recordId = await repository.create(
      nombre: 'Registro prueba',
      area: 'Recepcion',
      cantidadProductos: 3,
      sourceLocation: 'SUM 01 002 01 01',
      productIds: [productId],
    );

    await repository.update(
      id: recordId,
      nombre: 'Registro prueba actualizado',
      area: 'Despacho',
      cantidadProductos: 11,
      sourceLocation: 'SUM 01 003 01 01',
      productIds: [productId],
    );

    final records = await repository.getAll();
    expect(records, hasLength(1));
    expect(records.first.cantidadProductos, 11);
    expect(records.first.nombre, 'Registro prueba actualizado');
    expect(records.first.area, 'Despacho');
    expect(records.first.sourceLocation, 'SUM 01 003 01 01');
  });
}
