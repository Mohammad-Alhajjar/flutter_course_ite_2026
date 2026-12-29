import 'package:get/state_manager.dart';

class CounterControllerWithGetBuilder extends GetxController {
  int counter = 0;

  void increament() {
    counter++;
    update();
  }

  void decreament() {
    counter--;
    update();
  }

  void reset() {
    counter = 0;
    update();
  }
}
