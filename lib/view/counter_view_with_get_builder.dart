import 'package:blabla/controllers/counter_controller_with_get_builder.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';

class CounterViewWithGetBuilder extends StatelessWidget {
  const CounterViewWithGetBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    CounterControllerWithGetBuilder counterController = Get.put(
      CounterControllerWithGetBuilder(),
    );
    return Scaffold(
      appBar: AppBar(title: Text("Getx With Builder")),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              counterController.increament();
            },
            child: Icon(Icons.add),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
              counterController.reset();
            },
            child: Icon(Icons.exposure_zero),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
              counterController.decreament();
            },
            child: Icon(Icons.remove),
          ),
        ],
      ),
      body: Center(
        // Consumer<CounterProvider>() // Provider
        // BlocBuilder<CounterBloc, CounterState>() // BLOC
        child: GetBuilder(
          init: CounterControllerWithGetBuilder(),
          builder: (CounterControllerWithGetBuilder controller) {
            return Text(
              controller.counter.toString(),
              style: TextStyle(fontSize: 50),
            );
          },
        ),
      ),
    );
  }
}
