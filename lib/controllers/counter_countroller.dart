import 'package:flutter/material.dart';

class CounterCountroller extends ChangeNotifier {
  int counter = 0;

  void increament() {
    counter++;
    notifyListeners();
  }

  void decreamet() {
    // if (counter < 0) {
    //   return;
    // }
    if (counter > 0) {
      counter--;
      notifyListeners();
    }
  }

  void reset() {
    counter = 0;
    notifyListeners();
  }
}
