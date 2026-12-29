import 'package:blabla/model/product_model.dart';
import 'package:dio/dio.dart';

class ProductService {
  Dio dio = Dio();
  late Response response;

  final String baseUrl = "https://dummyjson.com";
  final String products = "products";
  final String addNewProduct = "add";

  Future<List<ProductModel>?> getAllProducts() async {
    try {
      response = await dio.get("$baseUrl/$products");
      if (response.statusCode == 200) {
        return List.generate(
          response.data["products"].length,
          (index) => ProductModel.fromMap(response.data["products"][index]),
        );
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<bool> createNewProduct({required ProductModel newProduct}) async {
    try {
      response = await dio.post(
        "$baseUrl/$products/$addNewProduct",
        data: newProduct.toMap(),
      );
      if (response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }
}
