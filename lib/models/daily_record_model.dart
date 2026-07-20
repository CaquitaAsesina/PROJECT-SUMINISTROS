import 'product_model.dart';

/// Modelo de dominio para un Registro diario (Modulo 2).
class DailyRecordModel {
  final int? id;
  final String nombre;
  final String area;
  final int cantidadProductos;
  final String? sourceLocation;
  final DateTime fecha;
  final List<ProductModel> productos;

  const DailyRecordModel({
    this.id,
    required this.nombre,
    required this.area,
    required this.cantidadProductos,
    this.sourceLocation,
    required this.fecha,
    required this.productos,
  });

  DailyRecordModel copyWith({
    int? id,
    String? nombre,
    String? area,
    int? cantidadProductos,
    String? sourceLocation,
    DateTime? fecha,
    List<ProductModel>? productos,
  }) {
    return DailyRecordModel(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      area: area ?? this.area,
      cantidadProductos: cantidadProductos ?? this.cantidadProductos,
      sourceLocation: sourceLocation ?? this.sourceLocation,
      fecha: fecha ?? this.fecha,
      productos: productos ?? this.productos,
    );
  }
}
