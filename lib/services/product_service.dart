import 'package:dio/dio.dart';
import 'package:rest_api_session_1/models/product_model.dart';

Future<List<ProductModel>?> getAllProducts() async {
  Dio dio = Dio();
  try {
    Response response = await dio.get("https://fakestoreapi.com/products");

    List<ProductModel> products = [];
    for (var i = 0; i < response.data.length; i++) {
      ProductModel product = ProductModel.fromMap(response.data[i]);
      products.add(product);
    }
    
    return products;
  } catch (e) {
    print(e);
    return null;
  }
}
