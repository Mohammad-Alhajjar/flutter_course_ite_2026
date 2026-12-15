class CounterState {}

class CounterInit extends CounterState {}

class CounterIncreamented extends CounterState {
  final int counterValueAfterIncreamnting;

  CounterIncreamented({required this.counterValueAfterIncreamnting});
}

class CounterDecreamented extends CounterState {
    final int counterValueAfterDecreamnting;

  CounterDecreamented({required this.counterValueAfterDecreamnting});
}
