import 'package:get/state_manager.dart';

class CounterControllerWithObs extends GetxController {
  RxInt counter = 0.obs;

  void increament() {
    counter.value++;
  }

  void decreament() {
    counter.value--;
  }

  void reset() {
    counter.value = 0;
  }
}
