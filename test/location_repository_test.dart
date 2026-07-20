import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suministros_app/core/config/app_config.dart';
import 'package:suministros_app/core/database/app_database.dart';
import 'package:suministros_app/repositories/location_repository.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  test('guarda y recupera un registro de ubicacion', () async {
    final repository = LocationRepository(database);

    await database.into(database.products).insert(
          ProductsCompanion.insert(name: 'Producto prueba'),
        );

    await repository.create(
      LocationRecordsCompanion.insert(
        locationCode: 'SUM-01-002-01-01',
        pasillo: 1,
        bahia: 2,
        nivel: 1,
        posicion: 1,
        productId: 1,
        stockTotal: 10,
        cantidadCajas: 2,
        unidadPorCaja: 5,
        unidadesSueltas: 0,
      ),
    );

    final records = await repository.getByLocation('SUM-01-002-01-01');

    expect(records, isNotEmpty);
    expect(records.first.locationCode, 'SUM-01-002-01-01');
  });

  test('genera la lista de ubicaciones del almacén para el dropdown', () {
    final locations = <String>[];
    for (var pasillo = 1; pasillo <= AppConfig.totalPasillos; pasillo++) {
      final bahias = AppConfig.bahiasPorPasillo(pasillo);
      for (final bahia in bahias) {
        for (var nivel = 1; nivel <= AppConfig.totalNiveles; nivel++) {
          for (var posicion = 1;
              posicion <= AppConfig.totalPosiciones;
              posicion++) {
            locations.add(
              '${AppConfig.locationPrefix} ${pasillo.toString().padLeft(2, '0')} ${bahia.toString().padLeft(3, '0')} ${nivel.toString().padLeft(2, '0')} ${posicion.toString().padLeft(2, '0')}',
            );
          }
        }
      }
    }

    expect(locations, contains('${AppConfig.locationPrefix} 01 002 01 01'));
    expect(locations, contains('${AppConfig.locationPrefix} 02 001 01 01'));
    expect(locations, contains('${AppConfig.locationPrefix} 02 003 01 01'));
    expect(
        locations, isNot(contains('${AppConfig.locationPrefix} 02 002 01 01')));
    expect(locations, contains('${AppConfig.locationPrefix} 02 012 04 02'));
    expect(locations.length, greaterThan(100));
  });
}
