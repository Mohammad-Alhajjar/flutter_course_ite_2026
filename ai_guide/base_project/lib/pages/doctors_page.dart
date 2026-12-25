import 'package:bloc_session_2/blocs/doctor_bloc/doctor_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorsPage extends StatelessWidget {
  const DoctorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DoctorBloc()..add(GetAllDoctorsEvent()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("Doctors Page")),
            body: Center(
              child: BlocBuilder<DoctorBloc, DoctorState>(
                builder: (context, state) {
                  if (state is DoctorSuccess) {
                    return ListView.builder(
                      itemCount: state.doctors.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: Image.network(
                            state.doctors[index].image!,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.warning),
                          ),
                          title: Text(
                            state.doctors[index].name ?? "unknown name",
                          ),
                          subtitle: Text(state.doctors[index].about ?? ""),
                        );
                      },
                    );
                  } else if (state is DoctorFailure) {
                    return Text(state.failureMessage);
                  } else {
                    return CircularProgressIndicator();
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
