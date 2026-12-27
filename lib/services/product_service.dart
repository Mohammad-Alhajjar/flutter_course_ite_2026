import 'package:dio/dio.dart';

import '../core/helpers/service_helper.dart';
import '../core/resources/app_url.dart';
import '../models/product_model.dart';

class ProductService {
  Dio dio = Dio();

  /// Fetches all products from the API and returns them as a list.
  Future<List<ProductModel>?> getAllProducts() async {
    try {
      final response = await dio.get(
        "${AppUrl.baseUrl}/${AppUrl.products}",
        options: Options(
          headers: ServiceHelper.getHeader(),
        ),
      );

      if (response.statusCode == 200) {
        List<dynamic> result = response.data as List<dynamic>;

        // List.generate(): creates a new list of the given length.
        // result.length is the number of items in the API data.
        // The callback builds the ProductModel for each index.
        // It returns a List<ProductModel>.
        List<ProductModel> products = List.generate(
          result.length,
          (index) => ProductModel.fromMap(
            result[index] as Map<String, dynamic>,
          ),
        );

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
