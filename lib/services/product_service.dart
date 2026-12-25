import 'package:dio/dio.dart';
import '../core/helpers/service_helper.dart';
import '../core/resources/app_url.dart';
import '../models/product_model.dart';

class ProductService {
  Dio dio = Dio();
  late Response response;

  Future<List<ProductModel>?> getAllProducts() async {
    try {
      response = await dio.get(
        "${AppUrl.baseUrl}/${AppUrl.products}",
        options: Options(headers: ServiceHelper.getHeader()),
      );
      if (response.statusCode == 200) {
        List<dynamic> data = response.data['products'] as List<dynamic>;
        List<ProductModel> products = List.generate(
          data.length,
          (index) =>
              ProductModel.fromMap(data[index] as Map<String, dynamic>),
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
