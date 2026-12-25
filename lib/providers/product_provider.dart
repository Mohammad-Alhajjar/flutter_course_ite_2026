import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import '../core/i18n/local_keys.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  List<ProductModel> products = [];
  bool isLoading = false;
  String errorMessage = '';

  ProductService productService = ProductService();

  bool _isDisposed = false;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  void _safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  Future<void> getAllProducts() async {
    if (isLoading) return;
    isLoading = true;
    errorMessage = '';
    _safeNotify();

    List<ProductModel>? result = await productService.getAllProducts();
    if (result != null) {
      products = result;
    } else {
      errorMessage = LocalKeys.getAllDataFailureMessage.tr();
    }
    isLoading = false;
    _safeNotify();
  }
}
