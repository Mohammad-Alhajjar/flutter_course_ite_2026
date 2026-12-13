import 'package:flutter/material.dart';
import 'package:s_m_session_1/controllers/counter_countroller.dart';

class CounterPageWithChangeNotifierPage extends StatelessWidget {
  CounterPageWithChangeNotifierPage({super.key});
  CounterCountroller counterCountroller = CounterCountroller();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              counterCountroller.increament();
            },
            child: Icon(Icons.add),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
              counterCountroller.decreamet();
            },
            child: Icon(Icons.remove),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
              counterCountroller.reset();
            },
            child: Icon(Icons.exposure_zero),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Press the button"),
            ListenableBuilder(
              listenable: counterCountroller,
              builder: (context, _) {
                return Text(
                  counterCountroller.counter.toString(),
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
