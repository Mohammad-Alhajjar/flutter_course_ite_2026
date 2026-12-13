import 'package:flutter/material.dart';

class CounterPageWithValueNotifierPage extends StatelessWidget {
  CounterPageWithValueNotifierPage({super.key});

  ValueNotifier<int> counter = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter.value++;
        },
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Press the button"),
            ValueListenableBuilder(
              valueListenable: counter,
              builder: (context, counterValue, _) {
                return Text(
                  counterValue.toString(),
                  style: TextStyle(fontSize: 50),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
