// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

import 'package:blabla/model/product_model.dart';
import 'package:blabla/service/product_service.dart';

class ProductController extends GetxController {
  ProductService productService = ProductService();

  RxList<dynamic> products = <dynamic>[].obs;
  RxBool isLoading = false.obs;
  RxString message = "".obs;

  @override
  onInit() {
    getAllProducts();
    super.onInit();
  }

  Future<void> getAllProducts() async {
    isLoading.value = true;

    List<ProductModel>? result = await productService.getAllProducts();

    if (result != null) {
      products.value = result;
    } else {
      message.value =
          "Failed to fetch data, check your internet connection and try again";
    }
    isLoading.value = false;
  }

  Future<void> createNewProduct({required ProductModel newProductData}) async {
    isLoading.value = true;

    bool result = await productService.createNewProduct(
      newProduct: newProductData,
    );

    if (result) {
      message.value = "";
      await getAllProducts();

      Get.showSnackbar(
        GetSnackBar(title: "Done", message: "created new product!"),
      );
      
    } else {
      message.value =
          "Failed to create product, check your internet connection and try again";
    }
    isLoading.value = false;
  }
}
