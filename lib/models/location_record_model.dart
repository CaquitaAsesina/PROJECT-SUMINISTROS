import 'product_model.dart';

/// Modelo de dominio para un registro de producto dentro de una ubicacion.
/// Incluye el producto ya resuelto (no solo el id) para facilitar el uso
/// directo en la UI sin joins manuales repetidos.
class LocationRecordModel {
  final int? id;
  final String locationCode;
  final int pasillo;
  final int bahia;
  final int nivel;
  final int posicion;
  final ProductModel product;
  final int stockTotal;
  final int cantidadCajas;
  final int unidadPorCaja;
  final int unidadesSueltas;
  final DateTime fecha;

  const LocationRecordModel({
    this.id,
    required this.locationCode,
    required this.pasillo,
    required this.bahia,
    required this.nivel,
    required this.posicion,
    required this.product,
    required this.stockTotal,
    required this.cantidadCajas,
    required this.unidadPorCaja,
    required this.unidadesSueltas,
    required this.fecha,
  });

  LocationRecordModel copyWith({
    int? id,
    String? locationCode,
    int? pasillo,
    int? bahia,
    int? nivel,
    int? posicion,
    ProductModel? product,
    int? stockTotal,
    int? cantidadCajas,
    int? unidadPorCaja,
    int? unidadesSueltas,
    DateTime? fecha,
  }) {
    return LocationRecordModel(
      id: id ?? this.id,
      locationCode: locationCode ?? this.locationCode,
      pasillo: pasillo ?? this.pasillo,
      bahia: bahia ?? this.bahia,
      nivel: nivel ?? this.nivel,
      posicion: posicion ?? this.posicion,
      product: product ?? this.product,
      stockTotal: stockTotal ?? this.stockTotal,
      cantidadCajas: cantidadCajas ?? this.cantidadCajas,
      unidadPorCaja: unidadPorCaja ?? this.unidadPorCaja,
      unidadesSueltas: unidadesSueltas ?? this.unidadesSueltas,
      fecha: fecha ?? this.fecha,
    );
  }
}
