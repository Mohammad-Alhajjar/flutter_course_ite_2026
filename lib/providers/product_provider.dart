import 'package:flutter/foundation.dart';
import 'package:provider_example/models/product_model.dart';
import 'package:provider_example/services/prodcut_service.dart';

class ProductProvider extends ChangeNotifier {
  List<ProductModel> products = [];
  bool isLoading = false;
  String errorMessage = '';

  ProdcutService prodcutService = ProdcutService();

  Future<void> getAllProducts() async {
    isLoading = true;
    notifyListeners();
    List<ProductModel>? result = await prodcutService.getAllProducts();
    if (result != null) {
      products = result;
    } else {
      errorMessage = 'failed to get products data, try again ...';
    }
    isLoading = false;
    notifyListeners();
  }
}
