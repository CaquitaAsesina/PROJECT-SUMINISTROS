/// Modelo de dominio para un Producto.
/// Es independiente de Drift para que las capas superiores (UI, controllers)
/// no dependan directamente del motor de base de datos.
class ProductModel {
  final int? id;
  final String name;
  final DateTime createdAt;

  const ProductModel({
    this.id,
    required this.name,
    required this.createdAt,
  });

  ProductModel copyWith({int? id, String? name, DateTime? createdAt}) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
