import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

/// Controller de Productos. Expone el estado del catalogo a la UI
/// mediante ChangeNotifier (Provider).
class ProductController extends ChangeNotifier {
  final ProductService _service;

  ProductController(this._service) {
    _loadProducts();
  }

  List<ProductModel> _products = [];
  bool _isLoading = false;
  String? _error;

  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> _loadProducts() async {
    _isLoading = true;
    notifyListeners();
    try {
      _products = await _service.getAllProducts();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() => _loadProducts();

  Future<bool> addProduct(String name) async {
    try {
      await _service.addProduct(name);
      await _loadProducts();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> deleteProduct(int id) async {
    await _service.deleteProduct(id);
    await _loadProducts();
  }
}
