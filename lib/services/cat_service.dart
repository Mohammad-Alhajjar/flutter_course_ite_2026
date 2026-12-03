import 'package:dio/dio.dart';
import 'package:rest_api_final/models/cat_model.dart';

Future<List<CatModel>?> getAllCats() async {
  Dio dio = Dio();
  try {
    Response response = await dio.get(
      "https://6b115cf51d9340df4e96c882.mockapi.io/api/v1/cats",
    );
    if (response.statusCode == 200) {
      List<CatModel> cats = [];
      for (var index = 0; index < response.data.length; index++) {
        CatModel cat = CatModel.fromMap(response.data[index]);
        cats.add(cat);
      }
      return cats;
    } else {
      return null;
    }
  } catch (e) {
    print(e);
    return null;
  }
}

Future<CatModel?> getOneCat({required int catId}) async {
  Dio dio = Dio();
  try {
    Response response = await dio.get(
      "https://6b115cf51d9340df4e96c882.mockapi.io/api/v1/cats/$catId",
    );
    if (response.statusCode == 200) {
      CatModel cat = CatModel.fromMap(response.data);
      return cat;
    } else {
      return null;
    }
  } catch (e) {
    print(e);
    return null;
  }
}

Future<bool> createCat({required CatModel newCat}) async {
  Dio dio = Dio();
  try {
    Response response = await dio.post(
      "https://6b115cf51d9340df4e96c882.mockapi.io/api/v1/cats",
      data: newCat.toMap(),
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

Future<bool> updateCat({required CatModel updatedCat}) async {
  Dio dio = Dio();
  try {
    Response response = await dio.put(
      "https://6b115cf51d9340df4e96c882.mockapi.io/api/v1/cats/${updatedCat.id}",
      data: updatedCat.toMap(),
    );
    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  } catch (e) {
    print(e);
    return false;
  }
}

Future<bool> deleteCat({required String deletedCatId}) async {
  Dio dio = Dio();
  try {
    Response response = await dio.delete(
      "https://6b115cf51d9340df4e96c882.mockapi.io/api/v1/cats/$deletedCatId",
    );
    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  } catch (e) {
    print(e);
    return false;
  }
}
