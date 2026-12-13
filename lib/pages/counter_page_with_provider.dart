import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:s_m_session_1/controllers/counter_countroller.dart';

class CounterPageWithProvider extends StatelessWidget {
  const CounterPageWithProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Provider Package")),
      // backgroundColor: Colors.red,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<CounterCountroller>().increament();
            },
            child: Icon(Icons.add),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterCountroller>().decreamet();
            },
            child: Icon(Icons.remove),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterCountroller>().reset();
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
            Text(
              context.watch<CounterCountroller>().counter.toString(),
              style: TextStyle(fontSize: 50),
            ),
          ],
        ),
      ),
    );
  }
}
