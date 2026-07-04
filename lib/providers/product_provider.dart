import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Product> _products = [];
  bool _isLoading = false;
  String _error = '';

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String get error => _error;

  // READ - Fetch all products
  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _products = await _apiService.getProducts();
    } catch (e) {
      _error = 'Error al cargar productos: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // CREATE
  Future<void> addProduct(Product product) async {
    _isLoading = true;
    notifyListeners();
    try {
      final newProduct = await _apiService.createProduct(product);
      _products.insert(0, newProduct);
    } catch (e) {
      _error = 'Error al crear producto: $e';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // UPDATE
  Future<void> updateProduct(int id, Map<String, dynamic> data) async {
    _isLoading = true;
    notifyListeners();
    try {
      final updatedProduct = await _apiService.updateProduct(id, data);
      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index] = updatedProduct;
      }
    } catch (e) {
      _error = 'Error al actualizar producto: $e';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // DELETE
  Future<void> deleteProduct(int id) async {
    try {
      final success = await _apiService.deleteProduct(id);
      if (success) {
        _products.removeWhere((p) => p.id == id);
        notifyListeners();
      }
    } catch (e) {
      _error = 'Error al eliminar producto: $e';
      rethrow;
    }
  }

  Product findById(int id) {
    return _products.firstWhere((prod) => prod.id == id);
  }
}
