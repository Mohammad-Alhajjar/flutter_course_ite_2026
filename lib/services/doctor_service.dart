import 'package:bloc_session_2/core/helpers/service_helper.dart';
import 'package:bloc_session_2/core/resources/app_url.dart';
import 'package:bloc_session_2/models/doctor_model.dart';
import 'package:dio/dio.dart';

class DoctorService {
  Dio dio = Dio();
  late Response response;

  Future<List<DoctorModel>?> getAll() async {
    try {
      response = await dio.get(
        "${AppUrl.baseUrl}/${AppUrl.doctors}",
        options: Options(headers: ServiceHelper.getHeader(isNeedToken: true)),
      );
      if (response.statusCode == 200) {
        List<DoctorModel> doctors = List.generate(
          response.data.length,
          (index) => DoctorModel.fromMap(response.data[index]),
        );
        return doctors;
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  void getOne() {}
  void create() {}
  void update() {}
  void delete() {}
}
