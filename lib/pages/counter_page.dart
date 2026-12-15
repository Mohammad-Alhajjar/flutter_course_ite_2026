import 'package:bloc_example/counter_bloc/counter_bloc.dart';
import 'package:bloc_example/counter_bloc/counter_event.dart';
import 'package:bloc_example/counter_bloc/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<CounterBloc>().add(IncreamentCounter());
        },
      ),
      body: Center(
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            if (state is CounterIncreamented) {
              return Text(state.counterValueAfterIncreamnting.toString());
            } else if (state is CounterDecreamented) {
              return Text(state.counterValueAfterDecreamnting.toString());
            } else {
              return Text("0");
            }
          },
        ),
      ),
    );
  }
}
