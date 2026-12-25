import 'package:dio/dio.dart';

import '../core/helpers/service_helper.dart';
import '../core/resources/app_sizes.dart';
import '../core/resources/app_url.dart';
import '../models/product_model.dart';

class ProductService {
  Dio dio = Dio();
  late Response response;

  Future<List<ProductModel>?> getAll() async {
    try {
      response = await dio.get(
        "${AppUrl.baseUrl}/${AppUrl.products}",
        options: Options(headers: ServiceHelper.getHeader()),
      );
      if (response.statusCode == AppSizes.successStatusCode) {
        List<ProductModel> products = List.generate(
          response.data.length,
          (index) => ProductModel.fromMap(response.data[index]),
        );
        return products;
      } else {
        return null;
      }
    } catch (_) {
      return null;
    }
  }

  void getOne() {}
  void create() {}
  void update() {}
  void delete() {}
}
