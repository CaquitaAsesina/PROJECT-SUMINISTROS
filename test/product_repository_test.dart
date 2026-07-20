import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suministros_app/core/database/app_database.dart';
import 'package:suministros_app/repositories/product_repository.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  test('syncConfiguredProducts agrega los productos faltantes del catalogo',
      () async {
    final repository = ProductRepository(database);
    await repository.create('Producto existente');

    await repository.syncConfiguredProducts([
      'Producto existente',
      'Producto nuevo',
    ]);

    final products = await repository.getAll();
    final names = products.map((product) => product.name).toList();

    expect(names, contains('Producto existente'));
    expect(names, contains('Producto nuevo'));
  });
}
