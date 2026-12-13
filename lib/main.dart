import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:s_m_session_1/controllers/counter_countroller.dart';
import 'package:s_m_session_1/pages/counter_page_with_change_notifier.dart';
import 'package:s_m_session_1/pages/counter_page_with_provider.dart';
import 'package:s_m_session_1/pages/counter_page_with_value_notifier_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChangeNotifierProvider(
        create: (BuildContext context) {
          return CounterCountroller();
        },
        child: CounterPageWithProvider(),
      ),
    );
  }
}
