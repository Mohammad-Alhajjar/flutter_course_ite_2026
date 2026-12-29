import 'package:blabla/controllers/counter_controller_with_obs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterViewWithObs extends StatelessWidget {
  const CounterViewWithObs({super.key});

  @override
  Widget build(BuildContext context) {
    CounterControllerWithObs controller = Get.put(CounterControllerWithObs());
    return Scaffold(
      appBar: AppBar(title: Text("Getx With Obs")),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              controller.increament();
            },
            child: Icon(Icons.add),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
              controller.reset();
            },
            child: Icon(Icons.exposure_zero),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
              controller.decreament();
            },
            child: Icon(Icons.remove),
          ),
        ],
      ),
      body: Obx(() {
        return Center(
          child: Text(
            controller.counter.value.toString(),
            style: TextStyle(fontSize: 50),
          ),
        );
      }),
    );
  }
}
