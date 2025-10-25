import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ShopProvider extends ChangeNotifier {
  final ApiService _apiService;

  List<ProductCategory> _categories = [];
  List<Product> _products = [];
  int? _selectedCategoryId;
  bool _isLoading = false;
  bool _isLoadingProducts = false;
  bool _isPurchasing = false;
  String? _errorMessage;
  int _currentPage = 1;
  bool _hasMore = true;

  ShopProvider(this._apiService);

  List<ProductCategory> get categories => _categories;
  List<Product> get products => _products;
  int? get selectedCategoryId => _selectedCategoryId;
  bool get isLoading => _isLoading;
  bool get isLoadingProducts => _isLoadingProducts;
  bool get isPurchasing => _isPurchasing;
  String? get errorMessage => _errorMessage;
  bool get hasMore => _hasMore;

  Future<void> loadCategories() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _categories = await _apiService.getCategories();
      _errorMessage = null;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = 'Ошибка загрузки категорий';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadProducts({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _products = [];
      _hasMore = true;
    }

    if (_isLoadingProducts || !_hasMore) return;

    _isLoadingProducts = true;
    if (refresh) {
      _errorMessage = null;
    }
    notifyListeners();

    try {
      final response = await _apiService.getProducts(
        categoryId: _selectedCategoryId,
        page: _currentPage,
      );

      if (refresh) {
        _products = response.results;
      } else {
        _products.addAll(response.results);
      }

      _hasMore = response.next != null;
      _currentPage++;
      _errorMessage = null;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = 'Ошибка загрузки товаров';
    }

    _isLoadingProducts = false;
    notifyListeners();
  }

  void selectCategory(int? categoryId) {
    if (_selectedCategoryId != categoryId) {
      _selectedCategoryId = categoryId;
      loadProducts(refresh: true);
    }
  }

  Future<PurchaseResult> purchaseProduct(int productId, int quantity) async {
    _isPurchasing = true;
    notifyListeners();

    try {
      final response = await _apiService.purchaseProduct(productId, quantity);
      _isPurchasing = false;
      notifyListeners();

      return PurchaseResult(
        success: true,
        message: response.message,
        newBalance: response.newBalance,
      );
    } on ApiException catch (e) {
      _isPurchasing = false;
      notifyListeners();

      return PurchaseResult(
        success: false,
        message: e.message,
      );
    } catch (e) {
      _isPurchasing = false;
      notifyListeners();

      return PurchaseResult(
        success: false,
        message: 'Ошибка при покупке',
      );
    }
  }
}

class PurchaseResult {
  final bool success;
  final String message;
  final int? newBalance;

  PurchaseResult({
    required this.success,
    required this.message,
    this.newBalance,
  });
}

