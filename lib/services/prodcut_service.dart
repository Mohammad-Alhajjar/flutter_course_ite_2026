import 'package:dio/dio.dart';
import 'package:provider_example/models/product_model.dart';

class ProdcutService {
  Future<List<ProductModel>?> getAllProducts() async {
    Dio dio = Dio();
    try {
      Response response = await dio.get("https://dummyjson.com/products");
      print(response.data);
      if (response.statusCode == 200) {
        List<ProductModel> products = List.generate(
          response.data["products"].length,
          (int index) {
            return ProductModel.fromMap(response.data["products"][index]);
          },
        );

        // List<ProductModel> products = [];
        // for (var i = 0; i < response.data["products"].length; i++) {
        //   ProductModel product = ProductModel.fromMap(
        //     response.data["products"][i],
        //   );
        //   products.add(product);
        // }

        return products;
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }
}
