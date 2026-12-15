import 'package:bloc_example/counter_bloc/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_event.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  int counter = 0;

  CounterBloc() : super(CounterInit()) {
    on<IncreamentCounter>((e, emit) {
      counter++;
      emit(CounterIncreamented(counterValueAfterIncreamnting: counter));
    });

    on<DecreamentCounter>((e, emit) {
      counter--;
      emit(CounterDecreamented(counterValueAfterDecreamnting: counter));
    });
  }
}
