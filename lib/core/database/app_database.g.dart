// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(Insertable<Product> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final int id;
  final String name;
  final DateTime createdAt;
  const Product(
      {required this.id, required this.name, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
    );
  }

  factory Product.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Product copyWith({int? id, String? name, DateTime? createdAt}) => Product(
        id: id ?? this.id,
        name: name ?? this.name,
        createdAt: createdAt ?? this.createdAt,
      );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Product> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProductsCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<DateTime>? createdAt}) {
    return ProductsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $LocationRecordsTable extends LocationRecords
    with TableInfo<$LocationRecordsTable, LocationRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _locationCodeMeta =
      const VerificationMeta('locationCode');
  @override
  late final GeneratedColumn<String> locationCode = GeneratedColumn<String>(
      'location_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _pasilloMeta =
      const VerificationMeta('pasillo');
  @override
  late final GeneratedColumn<int> pasillo = GeneratedColumn<int>(
      'pasillo', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _bahiaMeta = const VerificationMeta('bahia');
  @override
  late final GeneratedColumn<int> bahia = GeneratedColumn<int>(
      'bahia', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _nivelMeta = const VerificationMeta('nivel');
  @override
  late final GeneratedColumn<int> nivel = GeneratedColumn<int>(
      'nivel', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _posicionMeta =
      const VerificationMeta('posicion');
  @override
  late final GeneratedColumn<int> posicion = GeneratedColumn<int>(
      'posicion', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _productIdMeta =
      const VerificationMeta('productId');
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
      'product_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES products (id)'));
  static const VerificationMeta _stockTotalMeta =
      const VerificationMeta('stockTotal');
  @override
  late final GeneratedColumn<int> stockTotal = GeneratedColumn<int>(
      'stock_total', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _cantidadCajasMeta =
      const VerificationMeta('cantidadCajas');
  @override
  late final GeneratedColumn<int> cantidadCajas = GeneratedColumn<int>(
      'cantidad_cajas', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _unidadPorCajaMeta =
      const VerificationMeta('unidadPorCaja');
  @override
  late final GeneratedColumn<int> unidadPorCaja = GeneratedColumn<int>(
      'unidad_por_caja', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _unidadesSueltasMeta =
      const VerificationMeta('unidadesSueltas');
  @override
  late final GeneratedColumn<int> unidadesSueltas = GeneratedColumn<int>(
      'unidades_sueltas', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
      'fecha', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        locationCode,
        pasillo,
        bahia,
        nivel,
        posicion,
        productId,
        stockTotal,
        cantidadCajas,
        unidadPorCaja,
        unidadesSueltas,
        fecha
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'location_records';
  @override
  VerificationContext validateIntegrity(Insertable<LocationRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('location_code')) {
      context.handle(
          _locationCodeMeta,
          locationCode.isAcceptableOrUnknown(
              data['location_code']!, _locationCodeMeta));
    } else if (isInserting) {
      context.missing(_locationCodeMeta);
    }
    if (data.containsKey('pasillo')) {
      context.handle(_pasilloMeta,
          pasillo.isAcceptableOrUnknown(data['pasillo']!, _pasilloMeta));
    } else if (isInserting) {
      context.missing(_pasilloMeta);
    }
    if (data.containsKey('bahia')) {
      context.handle(
          _bahiaMeta, bahia.isAcceptableOrUnknown(data['bahia']!, _bahiaMeta));
    } else if (isInserting) {
      context.missing(_bahiaMeta);
    }
    if (data.containsKey('nivel')) {
      context.handle(
          _nivelMeta, nivel.isAcceptableOrUnknown(data['nivel']!, _nivelMeta));
    } else if (isInserting) {
      context.missing(_nivelMeta);
    }
    if (data.containsKey('posicion')) {
      context.handle(_posicionMeta,
          posicion.isAcceptableOrUnknown(data['posicion']!, _posicionMeta));
    } else if (isInserting) {
      context.missing(_posicionMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('stock_total')) {
      context.handle(
          _stockTotalMeta,
          stockTotal.isAcceptableOrUnknown(
              data['stock_total']!, _stockTotalMeta));
    } else if (isInserting) {
      context.missing(_stockTotalMeta);
    }
    if (data.containsKey('cantidad_cajas')) {
      context.handle(
          _cantidadCajasMeta,
          cantidadCajas.isAcceptableOrUnknown(
              data['cantidad_cajas']!, _cantidadCajasMeta));
    } else if (isInserting) {
      context.missing(_cantidadCajasMeta);
    }
    if (data.containsKey('unidad_por_caja')) {
      context.handle(
          _unidadPorCajaMeta,
          unidadPorCaja.isAcceptableOrUnknown(
              data['unidad_por_caja']!, _unidadPorCajaMeta));
    } else if (isInserting) {
      context.missing(_unidadPorCajaMeta);
    }
    if (data.containsKey('unidades_sueltas')) {
      context.handle(
          _unidadesSueltasMeta,
          unidadesSueltas.isAcceptableOrUnknown(
              data['unidades_sueltas']!, _unidadesSueltasMeta));
    } else if (isInserting) {
      context.missing(_unidadesSueltasMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
          _fechaMeta, fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocationRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocationRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      locationCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}location_code'])!,
      pasillo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pasillo'])!,
      bahia: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}bahia'])!,
      nivel: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}nivel'])!,
      posicion: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}posicion'])!,
      productId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}product_id'])!,
      stockTotal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}stock_total'])!,
      cantidadCajas: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cantidad_cajas'])!,
      unidadPorCaja: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}unidad_por_caja'])!,
      unidadesSueltas: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}unidades_sueltas'])!,
      fecha: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}fecha'])!,
    );
  }

  @override
  $LocationRecordsTable createAlias(String alias) {
    return $LocationRecordsTable(attachedDatabase, alias);
  }
}

class LocationRecord extends DataClass implements Insertable<LocationRecord> {
  final int id;

  /// Codigo completo de la ubicacion. Ej: "SUM-01-002-01-01"
  final String locationCode;

  /// Componentes individuales, guardados por separado para poder filtrar
  /// y generar la jerarquia sin tener que parsear el texto cada vez.
  final int pasillo;
  final int bahia;
  final int nivel;
  final int posicion;
  final int productId;
  final int stockTotal;
  final int cantidadCajas;
  final int unidadPorCaja;
  final int unidadesSueltas;

  /// Fecha y hora de registro, generada automaticamente (no editable).
  final DateTime fecha;
  const LocationRecord(
      {required this.id,
      required this.locationCode,
      required this.pasillo,
      required this.bahia,
      required this.nivel,
      required this.posicion,
      required this.productId,
      required this.stockTotal,
      required this.cantidadCajas,
      required this.unidadPorCaja,
      required this.unidadesSueltas,
      required this.fecha});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['location_code'] = Variable<String>(locationCode);
    map['pasillo'] = Variable<int>(pasillo);
    map['bahia'] = Variable<int>(bahia);
    map['nivel'] = Variable<int>(nivel);
    map['posicion'] = Variable<int>(posicion);
    map['product_id'] = Variable<int>(productId);
    map['stock_total'] = Variable<int>(stockTotal);
    map['cantidad_cajas'] = Variable<int>(cantidadCajas);
    map['unidad_por_caja'] = Variable<int>(unidadPorCaja);
    map['unidades_sueltas'] = Variable<int>(unidadesSueltas);
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  LocationRecordsCompanion toCompanion(bool nullToAbsent) {
    return LocationRecordsCompanion(
      id: Value(id),
      locationCode: Value(locationCode),
      pasillo: Value(pasillo),
      bahia: Value(bahia),
      nivel: Value(nivel),
      posicion: Value(posicion),
      productId: Value(productId),
      stockTotal: Value(stockTotal),
      cantidadCajas: Value(cantidadCajas),
      unidadPorCaja: Value(unidadPorCaja),
      unidadesSueltas: Value(unidadesSueltas),
      fecha: Value(fecha),
    );
  }

  factory LocationRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocationRecord(
      id: serializer.fromJson<int>(json['id']),
      locationCode: serializer.fromJson<String>(json['locationCode']),
      pasillo: serializer.fromJson<int>(json['pasillo']),
      bahia: serializer.fromJson<int>(json['bahia']),
      nivel: serializer.fromJson<int>(json['nivel']),
      posicion: serializer.fromJson<int>(json['posicion']),
      productId: serializer.fromJson<int>(json['productId']),
      stockTotal: serializer.fromJson<int>(json['stockTotal']),
      cantidadCajas: serializer.fromJson<int>(json['cantidadCajas']),
      unidadPorCaja: serializer.fromJson<int>(json['unidadPorCaja']),
      unidadesSueltas: serializer.fromJson<int>(json['unidadesSueltas']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'locationCode': serializer.toJson<String>(locationCode),
      'pasillo': serializer.toJson<int>(pasillo),
      'bahia': serializer.toJson<int>(bahia),
      'nivel': serializer.toJson<int>(nivel),
      'posicion': serializer.toJson<int>(posicion),
      'productId': serializer.toJson<int>(productId),
      'stockTotal': serializer.toJson<int>(stockTotal),
      'cantidadCajas': serializer.toJson<int>(cantidadCajas),
      'unidadPorCaja': serializer.toJson<int>(unidadPorCaja),
      'unidadesSueltas': serializer.toJson<int>(unidadesSueltas),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  LocationRecord copyWith(
          {int? id,
          String? locationCode,
          int? pasillo,
          int? bahia,
          int? nivel,
          int? posicion,
          int? productId,
          int? stockTotal,
          int? cantidadCajas,
          int? unidadPorCaja,
          int? unidadesSueltas,
          DateTime? fecha}) =>
      LocationRecord(
        id: id ?? this.id,
        locationCode: locationCode ?? this.locationCode,
        pasillo: pasillo ?? this.pasillo,
        bahia: bahia ?? this.bahia,
        nivel: nivel ?? this.nivel,
        posicion: posicion ?? this.posicion,
        productId: productId ?? this.productId,
        stockTotal: stockTotal ?? this.stockTotal,
        cantidadCajas: cantidadCajas ?? this.cantidadCajas,
        unidadPorCaja: unidadPorCaja ?? this.unidadPorCaja,
        unidadesSueltas: unidadesSueltas ?? this.unidadesSueltas,
        fecha: fecha ?? this.fecha,
      );
  LocationRecord copyWithCompanion(LocationRecordsCompanion data) {
    return LocationRecord(
      id: data.id.present ? data.id.value : this.id,
      locationCode: data.locationCode.present
          ? data.locationCode.value
          : this.locationCode,
      pasillo: data.pasillo.present ? data.pasillo.value : this.pasillo,
      bahia: data.bahia.present ? data.bahia.value : this.bahia,
      nivel: data.nivel.present ? data.nivel.value : this.nivel,
      posicion: data.posicion.present ? data.posicion.value : this.posicion,
      productId: data.productId.present ? data.productId.value : this.productId,
      stockTotal:
          data.stockTotal.present ? data.stockTotal.value : this.stockTotal,
      cantidadCajas: data.cantidadCajas.present
          ? data.cantidadCajas.value
          : this.cantidadCajas,
      unidadPorCaja: data.unidadPorCaja.present
          ? data.unidadPorCaja.value
          : this.unidadPorCaja,
      unidadesSueltas: data.unidadesSueltas.present
          ? data.unidadesSueltas.value
          : this.unidadesSueltas,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocationRecord(')
          ..write('id: $id, ')
          ..write('locationCode: $locationCode, ')
          ..write('pasillo: $pasillo, ')
          ..write('bahia: $bahia, ')
          ..write('nivel: $nivel, ')
          ..write('posicion: $posicion, ')
          ..write('productId: $productId, ')
          ..write('stockTotal: $stockTotal, ')
          ..write('cantidadCajas: $cantidadCajas, ')
          ..write('unidadPorCaja: $unidadPorCaja, ')
          ..write('unidadesSueltas: $unidadesSueltas, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      locationCode,
      pasillo,
      bahia,
      nivel,
      posicion,
      productId,
      stockTotal,
      cantidadCajas,
      unidadPorCaja,
      unidadesSueltas,
      fecha);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationRecord &&
          other.id == this.id &&
          other.locationCode == this.locationCode &&
          other.pasillo == this.pasillo &&
          other.bahia == this.bahia &&
          other.nivel == this.nivel &&
          other.posicion == this.posicion &&
          other.productId == this.productId &&
          other.stockTotal == this.stockTotal &&
          other.cantidadCajas == this.cantidadCajas &&
          other.unidadPorCaja == this.unidadPorCaja &&
          other.unidadesSueltas == this.unidadesSueltas &&
          other.fecha == this.fecha);
}

class LocationRecordsCompanion extends UpdateCompanion<LocationRecord> {
  final Value<int> id;
  final Value<String> locationCode;
  final Value<int> pasillo;
  final Value<int> bahia;
  final Value<int> nivel;
  final Value<int> posicion;
  final Value<int> productId;
  final Value<int> stockTotal;
  final Value<int> cantidadCajas;
  final Value<int> unidadPorCaja;
  final Value<int> unidadesSueltas;
  final Value<DateTime> fecha;
  const LocationRecordsCompanion({
    this.id = const Value.absent(),
    this.locationCode = const Value.absent(),
    this.pasillo = const Value.absent(),
    this.bahia = const Value.absent(),
    this.nivel = const Value.absent(),
    this.posicion = const Value.absent(),
    this.productId = const Value.absent(),
    this.stockTotal = const Value.absent(),
    this.cantidadCajas = const Value.absent(),
    this.unidadPorCaja = const Value.absent(),
    this.unidadesSueltas = const Value.absent(),
    this.fecha = const Value.absent(),
  });
  LocationRecordsCompanion.insert({
    this.id = const Value.absent(),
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
    this.fecha = const Value.absent(),
  })  : locationCode = Value(locationCode),
        pasillo = Value(pasillo),
        bahia = Value(bahia),
        nivel = Value(nivel),
        posicion = Value(posicion),
        productId = Value(productId),
        stockTotal = Value(stockTotal),
        cantidadCajas = Value(cantidadCajas),
        unidadPorCaja = Value(unidadPorCaja),
        unidadesSueltas = Value(unidadesSueltas);
  static Insertable<LocationRecord> custom({
    Expression<int>? id,
    Expression<String>? locationCode,
    Expression<int>? pasillo,
    Expression<int>? bahia,
    Expression<int>? nivel,
    Expression<int>? posicion,
    Expression<int>? productId,
    Expression<int>? stockTotal,
    Expression<int>? cantidadCajas,
    Expression<int>? unidadPorCaja,
    Expression<int>? unidadesSueltas,
    Expression<DateTime>? fecha,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (locationCode != null) 'location_code': locationCode,
      if (pasillo != null) 'pasillo': pasillo,
      if (bahia != null) 'bahia': bahia,
      if (nivel != null) 'nivel': nivel,
      if (posicion != null) 'posicion': posicion,
      if (productId != null) 'product_id': productId,
      if (stockTotal != null) 'stock_total': stockTotal,
      if (cantidadCajas != null) 'cantidad_cajas': cantidadCajas,
      if (unidadPorCaja != null) 'unidad_por_caja': unidadPorCaja,
      if (unidadesSueltas != null) 'unidades_sueltas': unidadesSueltas,
      if (fecha != null) 'fecha': fecha,
    });
  }

  LocationRecordsCompanion copyWith(
      {Value<int>? id,
      Value<String>? locationCode,
      Value<int>? pasillo,
      Value<int>? bahia,
      Value<int>? nivel,
      Value<int>? posicion,
      Value<int>? productId,
      Value<int>? stockTotal,
      Value<int>? cantidadCajas,
      Value<int>? unidadPorCaja,
      Value<int>? unidadesSueltas,
      Value<DateTime>? fecha}) {
    return LocationRecordsCompanion(
      id: id ?? this.id,
      locationCode: locationCode ?? this.locationCode,
      pasillo: pasillo ?? this.pasillo,
      bahia: bahia ?? this.bahia,
      nivel: nivel ?? this.nivel,
      posicion: posicion ?? this.posicion,
      productId: productId ?? this.productId,
      stockTotal: stockTotal ?? this.stockTotal,
      cantidadCajas: cantidadCajas ?? this.cantidadCajas,
      unidadPorCaja: unidadPorCaja ?? this.unidadPorCaja,
      unidadesSueltas: unidadesSueltas ?? this.unidadesSueltas,
      fecha: fecha ?? this.fecha,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (locationCode.present) {
      map['location_code'] = Variable<String>(locationCode.value);
    }
    if (pasillo.present) {
      map['pasillo'] = Variable<int>(pasillo.value);
    }
    if (bahia.present) {
      map['bahia'] = Variable<int>(bahia.value);
    }
    if (nivel.present) {
      map['nivel'] = Variable<int>(nivel.value);
    }
    if (posicion.present) {
      map['posicion'] = Variable<int>(posicion.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (stockTotal.present) {
      map['stock_total'] = Variable<int>(stockTotal.value);
    }
    if (cantidadCajas.present) {
      map['cantidad_cajas'] = Variable<int>(cantidadCajas.value);
    }
    if (unidadPorCaja.present) {
      map['unidad_por_caja'] = Variable<int>(unidadPorCaja.value);
    }
    if (unidadesSueltas.present) {
      map['unidades_sueltas'] = Variable<int>(unidadesSueltas.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationRecordsCompanion(')
          ..write('id: $id, ')
          ..write('locationCode: $locationCode, ')
          ..write('pasillo: $pasillo, ')
          ..write('bahia: $bahia, ')
          ..write('nivel: $nivel, ')
          ..write('posicion: $posicion, ')
          ..write('productId: $productId, ')
          ..write('stockTotal: $stockTotal, ')
          ..write('cantidadCajas: $cantidadCajas, ')
          ..write('unidadPorCaja: $unidadPorCaja, ')
          ..write('unidadesSueltas: $unidadesSueltas, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }
}

class $DailyRecordsTable extends DailyRecords
    with TableInfo<$DailyRecordsTable, DailyRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
      'nombre', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _areaMeta = const VerificationMeta('area');
  @override
  late final GeneratedColumn<String> area = GeneratedColumn<String>(
      'area', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cantidadProductosMeta =
      const VerificationMeta('cantidadProductos');
  @override
  late final GeneratedColumn<int> cantidadProductos = GeneratedColumn<int>(
      'cantidad_productos', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _sourceLocationMeta =
      const VerificationMeta('sourceLocation');
  @override
  late final GeneratedColumn<String> sourceLocation = GeneratedColumn<String>(
      'source_location', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
      'fecha', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, nombre, area, cantidadProductos, sourceLocation, fecha];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_records';
  @override
  VerificationContext validateIntegrity(Insertable<DailyRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(_nombreMeta,
          nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta));
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('area')) {
      context.handle(
          _areaMeta, area.isAcceptableOrUnknown(data['area']!, _areaMeta));
    } else if (isInserting) {
      context.missing(_areaMeta);
    }
    if (data.containsKey('cantidad_productos')) {
      context.handle(
          _cantidadProductosMeta,
          cantidadProductos.isAcceptableOrUnknown(
              data['cantidad_productos']!, _cantidadProductosMeta));
    }
    if (data.containsKey('source_location')) {
      context.handle(
          _sourceLocationMeta,
          sourceLocation.isAcceptableOrUnknown(
              data['source_location']!, _sourceLocationMeta));
    }
    if (data.containsKey('fecha')) {
      context.handle(
          _fechaMeta, fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nombre'])!,
      area: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}area'])!,
      cantidadProductos: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}cantidad_productos'])!,
      sourceLocation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_location']),
      fecha: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}fecha'])!,
    );
  }

  @override
  $DailyRecordsTable createAlias(String alias) {
    return $DailyRecordsTable(attachedDatabase, alias);
  }
}

class DailyRecord extends DataClass implements Insertable<DailyRecord> {
  final int id;
  final String nombre;
  final String area;
  final int cantidadProductos;
  final String? sourceLocation;
  final DateTime fecha;
  const DailyRecord(
      {required this.id,
      required this.nombre,
      required this.area,
      required this.cantidadProductos,
      this.sourceLocation,
      required this.fecha});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['area'] = Variable<String>(area);
    map['cantidad_productos'] = Variable<int>(cantidadProductos);
    if (!nullToAbsent || sourceLocation != null) {
      map['source_location'] = Variable<String>(sourceLocation);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  DailyRecordsCompanion toCompanion(bool nullToAbsent) {
    return DailyRecordsCompanion(
      id: Value(id),
      nombre: Value(nombre),
      area: Value(area),
      cantidadProductos: Value(cantidadProductos),
      sourceLocation: sourceLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceLocation),
      fecha: Value(fecha),
    );
  }

  factory DailyRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyRecord(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      area: serializer.fromJson<String>(json['area']),
      cantidadProductos: serializer.fromJson<int>(json['cantidadProductos']),
      sourceLocation: serializer.fromJson<String?>(json['sourceLocation']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'area': serializer.toJson<String>(area),
      'cantidadProductos': serializer.toJson<int>(cantidadProductos),
      'sourceLocation': serializer.toJson<String?>(sourceLocation),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  DailyRecord copyWith(
          {int? id,
          String? nombre,
          String? area,
          int? cantidadProductos,
          Value<String?> sourceLocation = const Value.absent(),
          DateTime? fecha}) =>
      DailyRecord(
        id: id ?? this.id,
        nombre: nombre ?? this.nombre,
        area: area ?? this.area,
        cantidadProductos: cantidadProductos ?? this.cantidadProductos,
        sourceLocation:
            sourceLocation.present ? sourceLocation.value : this.sourceLocation,
        fecha: fecha ?? this.fecha,
      );
  DailyRecord copyWithCompanion(DailyRecordsCompanion data) {
    return DailyRecord(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      area: data.area.present ? data.area.value : this.area,
      cantidadProductos: data.cantidadProductos.present
          ? data.cantidadProductos.value
          : this.cantidadProductos,
      sourceLocation: data.sourceLocation.present
          ? data.sourceLocation.value
          : this.sourceLocation,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyRecord(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('area: $area, ')
          ..write('cantidadProductos: $cantidadProductos, ')
          ..write('sourceLocation: $sourceLocation, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nombre, area, cantidadProductos, sourceLocation, fecha);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyRecord &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.area == this.area &&
          other.cantidadProductos == this.cantidadProductos &&
          other.sourceLocation == this.sourceLocation &&
          other.fecha == this.fecha);
}

class DailyRecordsCompanion extends UpdateCompanion<DailyRecord> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String> area;
  final Value<int> cantidadProductos;
  final Value<String?> sourceLocation;
  final Value<DateTime> fecha;
  const DailyRecordsCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.area = const Value.absent(),
    this.cantidadProductos = const Value.absent(),
    this.sourceLocation = const Value.absent(),
    this.fecha = const Value.absent(),
  });
  DailyRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required String area,
    this.cantidadProductos = const Value.absent(),
    this.sourceLocation = const Value.absent(),
    this.fecha = const Value.absent(),
  })  : nombre = Value(nombre),
        area = Value(area);
  static Insertable<DailyRecord> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? area,
    Expression<int>? cantidadProductos,
    Expression<String>? sourceLocation,
    Expression<DateTime>? fecha,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (area != null) 'area': area,
      if (cantidadProductos != null) 'cantidad_productos': cantidadProductos,
      if (sourceLocation != null) 'source_location': sourceLocation,
      if (fecha != null) 'fecha': fecha,
    });
  }

  DailyRecordsCompanion copyWith(
      {Value<int>? id,
      Value<String>? nombre,
      Value<String>? area,
      Value<int>? cantidadProductos,
      Value<String?>? sourceLocation,
      Value<DateTime>? fecha}) {
    return DailyRecordsCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      area: area ?? this.area,
      cantidadProductos: cantidadProductos ?? this.cantidadProductos,
      sourceLocation: sourceLocation ?? this.sourceLocation,
      fecha: fecha ?? this.fecha,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (area.present) {
      map['area'] = Variable<String>(area.value);
    }
    if (cantidadProductos.present) {
      map['cantidad_productos'] = Variable<int>(cantidadProductos.value);
    }
    if (sourceLocation.present) {
      map['source_location'] = Variable<String>(sourceLocation.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyRecordsCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('area: $area, ')
          ..write('cantidadProductos: $cantidadProductos, ')
          ..write('sourceLocation: $sourceLocation, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }
}

class $DailyRecordProductsTable extends DailyRecordProducts
    with TableInfo<$DailyRecordProductsTable, DailyRecordProduct> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyRecordProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dailyRecordIdMeta =
      const VerificationMeta('dailyRecordId');
  @override
  late final GeneratedColumn<int> dailyRecordId = GeneratedColumn<int>(
      'daily_record_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES daily_records (id) ON DELETE CASCADE'));
  static const VerificationMeta _productIdMeta =
      const VerificationMeta('productId');
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
      'product_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES products (id)'));
  @override
  List<GeneratedColumn> get $columns => [id, dailyRecordId, productId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_record_products';
  @override
  VerificationContext validateIntegrity(Insertable<DailyRecordProduct> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('daily_record_id')) {
      context.handle(
          _dailyRecordIdMeta,
          dailyRecordId.isAcceptableOrUnknown(
              data['daily_record_id']!, _dailyRecordIdMeta));
    } else if (isInserting) {
      context.missing(_dailyRecordIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyRecordProduct map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyRecordProduct(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dailyRecordId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}daily_record_id'])!,
      productId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}product_id'])!,
    );
  }

  @override
  $DailyRecordProductsTable createAlias(String alias) {
    return $DailyRecordProductsTable(attachedDatabase, alias);
  }
}

class DailyRecordProduct extends DataClass
    implements Insertable<DailyRecordProduct> {
  final int id;
  final int dailyRecordId;
  final int productId;
  const DailyRecordProduct(
      {required this.id, required this.dailyRecordId, required this.productId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['daily_record_id'] = Variable<int>(dailyRecordId);
    map['product_id'] = Variable<int>(productId);
    return map;
  }

  DailyRecordProductsCompanion toCompanion(bool nullToAbsent) {
    return DailyRecordProductsCompanion(
      id: Value(id),
      dailyRecordId: Value(dailyRecordId),
      productId: Value(productId),
    );
  }

  factory DailyRecordProduct.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyRecordProduct(
      id: serializer.fromJson<int>(json['id']),
      dailyRecordId: serializer.fromJson<int>(json['dailyRecordId']),
      productId: serializer.fromJson<int>(json['productId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dailyRecordId': serializer.toJson<int>(dailyRecordId),
      'productId': serializer.toJson<int>(productId),
    };
  }

  DailyRecordProduct copyWith({int? id, int? dailyRecordId, int? productId}) =>
      DailyRecordProduct(
        id: id ?? this.id,
        dailyRecordId: dailyRecordId ?? this.dailyRecordId,
        productId: productId ?? this.productId,
      );
  DailyRecordProduct copyWithCompanion(DailyRecordProductsCompanion data) {
    return DailyRecordProduct(
      id: data.id.present ? data.id.value : this.id,
      dailyRecordId: data.dailyRecordId.present
          ? data.dailyRecordId.value
          : this.dailyRecordId,
      productId: data.productId.present ? data.productId.value : this.productId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyRecordProduct(')
          ..write('id: $id, ')
          ..write('dailyRecordId: $dailyRecordId, ')
          ..write('productId: $productId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dailyRecordId, productId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyRecordProduct &&
          other.id == this.id &&
          other.dailyRecordId == this.dailyRecordId &&
          other.productId == this.productId);
}

class DailyRecordProductsCompanion extends UpdateCompanion<DailyRecordProduct> {
  final Value<int> id;
  final Value<int> dailyRecordId;
  final Value<int> productId;
  const DailyRecordProductsCompanion({
    this.id = const Value.absent(),
    this.dailyRecordId = const Value.absent(),
    this.productId = const Value.absent(),
  });
  DailyRecordProductsCompanion.insert({
    this.id = const Value.absent(),
    required int dailyRecordId,
    required int productId,
  })  : dailyRecordId = Value(dailyRecordId),
        productId = Value(productId);
  static Insertable<DailyRecordProduct> custom({
    Expression<int>? id,
    Expression<int>? dailyRecordId,
    Expression<int>? productId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dailyRecordId != null) 'daily_record_id': dailyRecordId,
      if (productId != null) 'product_id': productId,
    });
  }

  DailyRecordProductsCompanion copyWith(
      {Value<int>? id, Value<int>? dailyRecordId, Value<int>? productId}) {
    return DailyRecordProductsCompanion(
      id: id ?? this.id,
      dailyRecordId: dailyRecordId ?? this.dailyRecordId,
      productId: productId ?? this.productId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dailyRecordId.present) {
      map['daily_record_id'] = Variable<int>(dailyRecordId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyRecordProductsCompanion(')
          ..write('id: $id, ')
          ..write('dailyRecordId: $dailyRecordId, ')
          ..write('productId: $productId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $LocationRecordsTable locationRecords =
      $LocationRecordsTable(this);
  late final $DailyRecordsTable dailyRecords = $DailyRecordsTable(this);
  late final $DailyRecordProductsTable dailyRecordProducts =
      $DailyRecordProductsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [products, locationRecords, dailyRecords, dailyRecordProducts];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('daily_records',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('daily_record_products', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$ProductsTableCreateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  required String name,
  Value<DateTime> createdAt,
});
typedef $$ProductsTableUpdateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<DateTime> createdAt,
});

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, Product> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LocationRecordsTable, List<LocationRecord>>
      _locationRecordsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.locationRecords,
              aliasName: 'products__id__location_records__product_id');

  $$LocationRecordsTableProcessedTableManager get locationRecordsRefs {
    final manager =
        $$LocationRecordsTableTableManager($_db, $_db.locationRecords)
            .filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_locationRecordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DailyRecordProductsTable,
      List<DailyRecordProduct>> _dailyRecordProductsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.dailyRecordProducts,
          aliasName: 'products__id__daily_record_products__product_id');

  $$DailyRecordProductsTableProcessedTableManager get dailyRecordProductsRefs {
    final manager =
        $$DailyRecordProductsTableTableManager($_db, $_db.dailyRecordProducts)
            .filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_dailyRecordProductsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> locationRecordsRefs(
      Expression<bool> Function($$LocationRecordsTableFilterComposer f) f) {
    final $$LocationRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.locationRecords,
        getReferencedColumn: (t) => t.productId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LocationRecordsTableFilterComposer(
              $db: $db,
              $table: $db.locationRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> dailyRecordProductsRefs(
      Expression<bool> Function($$DailyRecordProductsTableFilterComposer f) f) {
    final $$DailyRecordProductsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.dailyRecordProducts,
        getReferencedColumn: (t) => t.productId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DailyRecordProductsTableFilterComposer(
              $db: $db,
              $table: $db.dailyRecordProducts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> locationRecordsRefs<T extends Object>(
      Expression<T> Function($$LocationRecordsTableAnnotationComposer a) f) {
    final $$LocationRecordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.locationRecords,
        getReferencedColumn: (t) => t.productId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LocationRecordsTableAnnotationComposer(
              $db: $db,
              $table: $db.locationRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> dailyRecordProductsRefs<T extends Object>(
      Expression<T> Function($$DailyRecordProductsTableAnnotationComposer a)
          f) {
    final $$DailyRecordProductsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.dailyRecordProducts,
            getReferencedColumn: (t) => t.productId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DailyRecordProductsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.dailyRecordProducts,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$ProductsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProductsTable,
    Product,
    $$ProductsTableFilterComposer,
    $$ProductsTableOrderingComposer,
    $$ProductsTableAnnotationComposer,
    $$ProductsTableCreateCompanionBuilder,
    $$ProductsTableUpdateCompanionBuilder,
    (Product, $$ProductsTableReferences),
    Product,
    PrefetchHooks Function(
        {bool locationRecordsRefs, bool dailyRecordProductsRefs})> {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ProductsCompanion(
            id: id,
            name: name,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ProductsCompanion.insert(
            id: id,
            name: name,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$ProductsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {locationRecordsRefs = false, dailyRecordProductsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (locationRecordsRefs) db.locationRecords,
                if (dailyRecordProductsRefs) db.dailyRecordProducts
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (locationRecordsRefs)
                    await $_getPrefetchedData<Product, $ProductsTable,
                            LocationRecord>(
                        currentTable: table,
                        referencedTable: $$ProductsTableReferences
                            ._locationRecordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProductsTableReferences(db, table, p0)
                                .locationRecordsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productId == item.id),
                        typedResults: items),
                  if (dailyRecordProductsRefs)
                    await $_getPrefetchedData<Product, $ProductsTable,
                            DailyRecordProduct>(
                        currentTable: table,
                        referencedTable: $$ProductsTableReferences
                            ._dailyRecordProductsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProductsTableReferences(db, table, p0)
                                .dailyRecordProductsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ProductsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ProductsTable,
    Product,
    $$ProductsTableFilterComposer,
    $$ProductsTableOrderingComposer,
    $$ProductsTableAnnotationComposer,
    $$ProductsTableCreateCompanionBuilder,
    $$ProductsTableUpdateCompanionBuilder,
    (Product, $$ProductsTableReferences),
    Product,
    PrefetchHooks Function(
        {bool locationRecordsRefs, bool dailyRecordProductsRefs})>;
typedef $$LocationRecordsTableCreateCompanionBuilder = LocationRecordsCompanion
    Function({
  Value<int> id,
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
  Value<DateTime> fecha,
});
typedef $$LocationRecordsTableUpdateCompanionBuilder = LocationRecordsCompanion
    Function({
  Value<int> id,
  Value<String> locationCode,
  Value<int> pasillo,
  Value<int> bahia,
  Value<int> nivel,
  Value<int> posicion,
  Value<int> productId,
  Value<int> stockTotal,
  Value<int> cantidadCajas,
  Value<int> unidadPorCaja,
  Value<int> unidadesSueltas,
  Value<DateTime> fecha,
});

final class $$LocationRecordsTableReferences extends BaseReferences<
    _$AppDatabase, $LocationRecordsTable, LocationRecord> {
  $$LocationRecordsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('location_records__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$ProductsTableTableManager($_db, $_db.products)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$LocationRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $LocationRecordsTable> {
  $$LocationRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get locationCode => $composableBuilder(
      column: $table.locationCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pasillo => $composableBuilder(
      column: $table.pasillo, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bahia => $composableBuilder(
      column: $table.bahia, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get nivel => $composableBuilder(
      column: $table.nivel, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get posicion => $composableBuilder(
      column: $table.posicion, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get stockTotal => $composableBuilder(
      column: $table.stockTotal, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cantidadCajas => $composableBuilder(
      column: $table.cantidadCajas, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get unidadPorCaja => $composableBuilder(
      column: $table.unidadPorCaja, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get unidadesSueltas => $composableBuilder(
      column: $table.unidadesSueltas,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnFilters(column));

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productId,
        referencedTable: $db.products,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductsTableFilterComposer(
              $db: $db,
              $table: $db.products,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LocationRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocationRecordsTable> {
  $$LocationRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get locationCode => $composableBuilder(
      column: $table.locationCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pasillo => $composableBuilder(
      column: $table.pasillo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get bahia => $composableBuilder(
      column: $table.bahia, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get nivel => $composableBuilder(
      column: $table.nivel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get posicion => $composableBuilder(
      column: $table.posicion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get stockTotal => $composableBuilder(
      column: $table.stockTotal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cantidadCajas => $composableBuilder(
      column: $table.cantidadCajas,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get unidadPorCaja => $composableBuilder(
      column: $table.unidadPorCaja,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get unidadesSueltas => $composableBuilder(
      column: $table.unidadesSueltas,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnOrderings(column));

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productId,
        referencedTable: $db.products,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductsTableOrderingComposer(
              $db: $db,
              $table: $db.products,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LocationRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocationRecordsTable> {
  $$LocationRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get locationCode => $composableBuilder(
      column: $table.locationCode, builder: (column) => column);

  GeneratedColumn<int> get pasillo =>
      $composableBuilder(column: $table.pasillo, builder: (column) => column);

  GeneratedColumn<int> get bahia =>
      $composableBuilder(column: $table.bahia, builder: (column) => column);

  GeneratedColumn<int> get nivel =>
      $composableBuilder(column: $table.nivel, builder: (column) => column);

  GeneratedColumn<int> get posicion =>
      $composableBuilder(column: $table.posicion, builder: (column) => column);

  GeneratedColumn<int> get stockTotal => $composableBuilder(
      column: $table.stockTotal, builder: (column) => column);

  GeneratedColumn<int> get cantidadCajas => $composableBuilder(
      column: $table.cantidadCajas, builder: (column) => column);

  GeneratedColumn<int> get unidadPorCaja => $composableBuilder(
      column: $table.unidadPorCaja, builder: (column) => column);

  GeneratedColumn<int> get unidadesSueltas => $composableBuilder(
      column: $table.unidadesSueltas, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productId,
        referencedTable: $db.products,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductsTableAnnotationComposer(
              $db: $db,
              $table: $db.products,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LocationRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocationRecordsTable,
    LocationRecord,
    $$LocationRecordsTableFilterComposer,
    $$LocationRecordsTableOrderingComposer,
    $$LocationRecordsTableAnnotationComposer,
    $$LocationRecordsTableCreateCompanionBuilder,
    $$LocationRecordsTableUpdateCompanionBuilder,
    (LocationRecord, $$LocationRecordsTableReferences),
    LocationRecord,
    PrefetchHooks Function({bool productId})> {
  $$LocationRecordsTableTableManager(
      _$AppDatabase db, $LocationRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocationRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocationRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocationRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> locationCode = const Value.absent(),
            Value<int> pasillo = const Value.absent(),
            Value<int> bahia = const Value.absent(),
            Value<int> nivel = const Value.absent(),
            Value<int> posicion = const Value.absent(),
            Value<int> productId = const Value.absent(),
            Value<int> stockTotal = const Value.absent(),
            Value<int> cantidadCajas = const Value.absent(),
            Value<int> unidadPorCaja = const Value.absent(),
            Value<int> unidadesSueltas = const Value.absent(),
            Value<DateTime> fecha = const Value.absent(),
          }) =>
              LocationRecordsCompanion(
            id: id,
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
            fecha: fecha,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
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
            Value<DateTime> fecha = const Value.absent(),
          }) =>
              LocationRecordsCompanion.insert(
            id: id,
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
            fecha: fecha,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$LocationRecordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({productId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (productId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productId,
                    referencedTable:
                        $$LocationRecordsTableReferences._productIdTable(db),
                    referencedColumn:
                        $$LocationRecordsTableReferences._productIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$LocationRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocationRecordsTable,
    LocationRecord,
    $$LocationRecordsTableFilterComposer,
    $$LocationRecordsTableOrderingComposer,
    $$LocationRecordsTableAnnotationComposer,
    $$LocationRecordsTableCreateCompanionBuilder,
    $$LocationRecordsTableUpdateCompanionBuilder,
    (LocationRecord, $$LocationRecordsTableReferences),
    LocationRecord,
    PrefetchHooks Function({bool productId})>;
typedef $$DailyRecordsTableCreateCompanionBuilder = DailyRecordsCompanion
    Function({
  Value<int> id,
  required String nombre,
  required String area,
  Value<int> cantidadProductos,
  Value<String?> sourceLocation,
  Value<DateTime> fecha,
});
typedef $$DailyRecordsTableUpdateCompanionBuilder = DailyRecordsCompanion
    Function({
  Value<int> id,
  Value<String> nombre,
  Value<String> area,
  Value<int> cantidadProductos,
  Value<String?> sourceLocation,
  Value<DateTime> fecha,
});

final class $$DailyRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $DailyRecordsTable, DailyRecord> {
  $$DailyRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DailyRecordProductsTable,
      List<DailyRecordProduct>> _dailyRecordProductsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.dailyRecordProducts,
          aliasName:
              'daily_records__id__daily_record_products__daily_record_id');

  $$DailyRecordProductsTableProcessedTableManager get dailyRecordProductsRefs {
    final manager = $$DailyRecordProductsTableTableManager(
            $_db, $_db.dailyRecordProducts)
        .filter((f) => f.dailyRecordId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_dailyRecordProductsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DailyRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyRecordsTable> {
  $$DailyRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get area => $composableBuilder(
      column: $table.area, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cantidadProductos => $composableBuilder(
      column: $table.cantidadProductos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceLocation => $composableBuilder(
      column: $table.sourceLocation,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnFilters(column));

  Expression<bool> dailyRecordProductsRefs(
      Expression<bool> Function($$DailyRecordProductsTableFilterComposer f) f) {
    final $$DailyRecordProductsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.dailyRecordProducts,
        getReferencedColumn: (t) => t.dailyRecordId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DailyRecordProductsTableFilterComposer(
              $db: $db,
              $table: $db.dailyRecordProducts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DailyRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyRecordsTable> {
  $$DailyRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get area => $composableBuilder(
      column: $table.area, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cantidadProductos => $composableBuilder(
      column: $table.cantidadProductos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceLocation => $composableBuilder(
      column: $table.sourceLocation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnOrderings(column));
}

class $$DailyRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyRecordsTable> {
  $$DailyRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get area =>
      $composableBuilder(column: $table.area, builder: (column) => column);

  GeneratedColumn<int> get cantidadProductos => $composableBuilder(
      column: $table.cantidadProductos, builder: (column) => column);

  GeneratedColumn<String> get sourceLocation => $composableBuilder(
      column: $table.sourceLocation, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  Expression<T> dailyRecordProductsRefs<T extends Object>(
      Expression<T> Function($$DailyRecordProductsTableAnnotationComposer a)
          f) {
    final $$DailyRecordProductsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.dailyRecordProducts,
            getReferencedColumn: (t) => t.dailyRecordId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DailyRecordProductsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.dailyRecordProducts,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$DailyRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyRecordsTable,
    DailyRecord,
    $$DailyRecordsTableFilterComposer,
    $$DailyRecordsTableOrderingComposer,
    $$DailyRecordsTableAnnotationComposer,
    $$DailyRecordsTableCreateCompanionBuilder,
    $$DailyRecordsTableUpdateCompanionBuilder,
    (DailyRecord, $$DailyRecordsTableReferences),
    DailyRecord,
    PrefetchHooks Function({bool dailyRecordProductsRefs})> {
  $$DailyRecordsTableTableManager(_$AppDatabase db, $DailyRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<String> area = const Value.absent(),
            Value<int> cantidadProductos = const Value.absent(),
            Value<String?> sourceLocation = const Value.absent(),
            Value<DateTime> fecha = const Value.absent(),
          }) =>
              DailyRecordsCompanion(
            id: id,
            nombre: nombre,
            area: area,
            cantidadProductos: cantidadProductos,
            sourceLocation: sourceLocation,
            fecha: fecha,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nombre,
            required String area,
            Value<int> cantidadProductos = const Value.absent(),
            Value<String?> sourceLocation = const Value.absent(),
            Value<DateTime> fecha = const Value.absent(),
          }) =>
              DailyRecordsCompanion.insert(
            id: id,
            nombre: nombre,
            area: area,
            cantidadProductos: cantidadProductos,
            sourceLocation: sourceLocation,
            fecha: fecha,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DailyRecordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({dailyRecordProductsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (dailyRecordProductsRefs) db.dailyRecordProducts
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (dailyRecordProductsRefs)
                    await $_getPrefetchedData<DailyRecord, $DailyRecordsTable,
                            DailyRecordProduct>(
                        currentTable: table,
                        referencedTable: $$DailyRecordsTableReferences
                            ._dailyRecordProductsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DailyRecordsTableReferences(db, table, p0)
                                .dailyRecordProductsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.dailyRecordId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DailyRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DailyRecordsTable,
    DailyRecord,
    $$DailyRecordsTableFilterComposer,
    $$DailyRecordsTableOrderingComposer,
    $$DailyRecordsTableAnnotationComposer,
    $$DailyRecordsTableCreateCompanionBuilder,
    $$DailyRecordsTableUpdateCompanionBuilder,
    (DailyRecord, $$DailyRecordsTableReferences),
    DailyRecord,
    PrefetchHooks Function({bool dailyRecordProductsRefs})>;
typedef $$DailyRecordProductsTableCreateCompanionBuilder
    = DailyRecordProductsCompanion Function({
  Value<int> id,
  required int dailyRecordId,
  required int productId,
});
typedef $$DailyRecordProductsTableUpdateCompanionBuilder
    = DailyRecordProductsCompanion Function({
  Value<int> id,
  Value<int> dailyRecordId,
  Value<int> productId,
});

final class $$DailyRecordProductsTableReferences extends BaseReferences<
    _$AppDatabase, $DailyRecordProductsTable, DailyRecordProduct> {
  $$DailyRecordProductsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DailyRecordsTable _dailyRecordIdTable(_$AppDatabase db) => db
      .dailyRecords
      .createAlias('daily_record_products__daily_record_id__daily_records__id');

  $$DailyRecordsTableProcessedTableManager get dailyRecordId {
    final $_column = $_itemColumn<int>('daily_record_id')!;

    final manager = $$DailyRecordsTableTableManager($_db, $_db.dailyRecords)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dailyRecordIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) => db.products
      .createAlias('daily_record_products__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$ProductsTableTableManager($_db, $_db.products)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DailyRecordProductsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyRecordProductsTable> {
  $$DailyRecordProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  $$DailyRecordsTableFilterComposer get dailyRecordId {
    final $$DailyRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.dailyRecordId,
        referencedTable: $db.dailyRecords,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DailyRecordsTableFilterComposer(
              $db: $db,
              $table: $db.dailyRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productId,
        referencedTable: $db.products,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductsTableFilterComposer(
              $db: $db,
              $table: $db.products,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DailyRecordProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyRecordProductsTable> {
  $$DailyRecordProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  $$DailyRecordsTableOrderingComposer get dailyRecordId {
    final $$DailyRecordsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.dailyRecordId,
        referencedTable: $db.dailyRecords,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DailyRecordsTableOrderingComposer(
              $db: $db,
              $table: $db.dailyRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productId,
        referencedTable: $db.products,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductsTableOrderingComposer(
              $db: $db,
              $table: $db.products,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DailyRecordProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyRecordProductsTable> {
  $$DailyRecordProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$DailyRecordsTableAnnotationComposer get dailyRecordId {
    final $$DailyRecordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.dailyRecordId,
        referencedTable: $db.dailyRecords,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DailyRecordsTableAnnotationComposer(
              $db: $db,
              $table: $db.dailyRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productId,
        referencedTable: $db.products,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductsTableAnnotationComposer(
              $db: $db,
              $table: $db.products,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DailyRecordProductsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyRecordProductsTable,
    DailyRecordProduct,
    $$DailyRecordProductsTableFilterComposer,
    $$DailyRecordProductsTableOrderingComposer,
    $$DailyRecordProductsTableAnnotationComposer,
    $$DailyRecordProductsTableCreateCompanionBuilder,
    $$DailyRecordProductsTableUpdateCompanionBuilder,
    (DailyRecordProduct, $$DailyRecordProductsTableReferences),
    DailyRecordProduct,
    PrefetchHooks Function({bool dailyRecordId, bool productId})> {
  $$DailyRecordProductsTableTableManager(
      _$AppDatabase db, $DailyRecordProductsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyRecordProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyRecordProductsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyRecordProductsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> dailyRecordId = const Value.absent(),
            Value<int> productId = const Value.absent(),
          }) =>
              DailyRecordProductsCompanion(
            id: id,
            dailyRecordId: dailyRecordId,
            productId: productId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int dailyRecordId,
            required int productId,
          }) =>
              DailyRecordProductsCompanion.insert(
            id: id,
            dailyRecordId: dailyRecordId,
            productId: productId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DailyRecordProductsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({dailyRecordId = false, productId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (dailyRecordId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.dailyRecordId,
                    referencedTable: $$DailyRecordProductsTableReferences
                        ._dailyRecordIdTable(db),
                    referencedColumn: $$DailyRecordProductsTableReferences
                        ._dailyRecordIdTable(db)
                        .id,
                  ) as T;
                }
                if (productId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productId,
                    referencedTable: $$DailyRecordProductsTableReferences
                        ._productIdTable(db),
                    referencedColumn: $$DailyRecordProductsTableReferences
                        ._productIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DailyRecordProductsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DailyRecordProductsTable,
    DailyRecordProduct,
    $$DailyRecordProductsTableFilterComposer,
    $$DailyRecordProductsTableOrderingComposer,
    $$DailyRecordProductsTableAnnotationComposer,
    $$DailyRecordProductsTableCreateCompanionBuilder,
    $$DailyRecordProductsTableUpdateCompanionBuilder,
    (DailyRecordProduct, $$DailyRecordProductsTableReferences),
    DailyRecordProduct,
    PrefetchHooks Function({bool dailyRecordId, bool productId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$LocationRecordsTableTableManager get locationRecords =>
      $$LocationRecordsTableTableManager(_db, _db.locationRecords);
  $$DailyRecordsTableTableManager get dailyRecords =>
      $$DailyRecordsTableTableManager(_db, _db.dailyRecords);
  $$DailyRecordProductsTableTableManager get dailyRecordProducts =>
      $$DailyRecordProductsTableTableManager(_db, _db.dailyRecordProducts);
}
