import 'package:dio/dio.dart';
import 'package:rest_api_final_v2/models/doctor_model.dart';
import 'package:rest_api_final_v2/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../main.dart';

Future<List<DoctorModel>?> getAllDoctors() async {
  Dio dio = Dio();
  try {
    Response response = await dio.get(
      "https://doctor-booking-app-backend-6f8j.onrender.com/doctors",
      options: Options(
        headers: {"Authorization": "Bearer ${storage.getString("token")}"},
      ),
    );
    if (response.statusCode == 200) {
      List<DoctorModel> doctors = [];
      for (var i = 0; i < response.data.length; i++) {
        DoctorModel doctor = DoctorModel.fromMap(response.data[i]);
        doctors.add(doctor);
      }
      return doctors;
    } else {
      return null;
    }
  } catch (e) {
    print(e);
    return null;
  }
}
