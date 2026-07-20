import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

/// Tabla de catalogo de productos.
/// Es el maestro de productos que se usa tanto en Ubicaciones
/// como en Registros diarios.
class Products extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100).unique()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Tabla de registros de producto por ubicacion.
/// Cada fila representa el stock de UN producto en UNA posicion especifica
/// del almacen (ej: SUM 01 002 01 01), en una fecha determinada.
class LocationRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Codigo completo de la ubicacion. Ej: "SUM-01-002-01-01"
  TextColumn get locationCode => text()();

  /// Componentes individuales, guardados por separado para poder filtrar
  /// y generar la jerarquia sin tener que parsear el texto cada vez.
  IntColumn get pasillo => integer()();
  IntColumn get bahia => integer()();
  IntColumn get nivel => integer()();
  IntColumn get posicion => integer()();

  IntColumn get productId => integer().references(Products, #id)();

  IntColumn get stockTotal => integer()();
  IntColumn get cantidadCajas => integer()();
  IntColumn get unidadPorCaja => integer()();
  IntColumn get unidadesSueltas => integer()();

  /// Fecha y hora de registro, generada automaticamente (no editable).
  DateTimeColumn get fecha => dateTime().withDefault(currentDateAndTime)();
}

/// Tabla de registros diarios (Modulo 2).
class DailyRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text().withLength(min: 1, max: 100)();
  TextColumn get area => text()();
  IntColumn get cantidadProductos => integer().withDefault(const Constant(0))();
  TextColumn get sourceLocation => text().nullable()();
  DateTimeColumn get fecha => dateTime().withDefault(currentDateAndTime)();
}

/// Tabla intermedia: productos seleccionados dentro de un registro diario
/// (relacion muchos a muchos entre DailyRecords y Products).
class DailyRecordProducts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get dailyRecordId =>
      integer().references(DailyRecords, #id, onDelete: KeyAction.cascade)();
  IntColumn get productId => integer().references(Products, #id)();
}

@DriftDatabase(
  tables: [Products, LocationRecords, DailyRecords, DailyRecordProducts],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  // Constructor alternativo util para tests (base de datos en memoria).
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 3) {
            await m.addColumn(dailyRecords, dailyRecords.sourceLocation);
          }
          if (from < 4) {
            await m.addColumn(dailyRecords, dailyRecords.cantidadProductos);
          }
        },
      );
}

/// Abre (o crea) el archivo fisico de la base de datos SQLite
/// en el directorio de documentos de la app.
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'suministros.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
