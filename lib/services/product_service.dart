import '../models/product_model.dart';
import '../repositories/product_repository.dart';

/// Capa de servicio para Productos.
/// Aqui viven reglas de negocio (ej: evitar duplicados) antes de
/// llegar al repositorio.
class ProductService {
  final ProductRepository _repository;

  ProductService(this._repository);

  Future<List<ProductModel>> getAllProducts() => _repository.getAll();

  Stream<List<ProductModel>> watchProducts() => _repository.watchAll();

  Future<ProductModel> addProduct(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('El nombre del producto no puede estar vacio');
    }
    return _repository.create(trimmed);
  }

  Future<void> deleteProduct(int id) => _repository.delete(id);
}
