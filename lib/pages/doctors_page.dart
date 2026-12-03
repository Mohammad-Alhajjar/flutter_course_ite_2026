import 'package:flutter/material.dart';
import 'package:rest_api_final_v2/services/doctor_service.dart';

import '../models/doctor_model.dart';

class DoctorsPage extends StatelessWidget {
  const DoctorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder(
          future: getAllDoctors(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List<DoctorModel> doctors = snapshot.data!;
              return ListView.builder(
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Image.network(doctors[index].image),
                    title: Text(doctors[index].name),
                    subtitle: Text(doctors[index].specialization),
                  );
                },
              );
            } else if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else {
              return Text("Error");
            }
          },
        ),
      ),
    );
  }
}
