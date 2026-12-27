import 'package:flutter/foundation.dart';

import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  List<ProductModel> products = [];

  bool isLoading = false;
  String errorMessage = '';

  ProductService productService = ProductService();

  /// Loads all products from the service and updates the UI state.
  Future<void> getAllProducts() async {

    isLoading = true;
    errorMessage = '';

    notifyListeners();

    List<ProductModel>? result =
        await productService.getAllProducts();

    if (result != null) {
      products = result;
    } else {
      errorMessage = 'Failed to load products';
    }

    isLoading = false;

    notifyListeners();
  }
}
