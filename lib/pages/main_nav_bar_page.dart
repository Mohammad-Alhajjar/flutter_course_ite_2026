import 'package:flutter/material.dart';
import 'package:rest_api_final/pages/cats_page.dart';
import 'package:rest_api_final/pages/history_page.dart';

class MainNavBarPage extends StatefulWidget {
  const MainNavBarPage({super.key});

  @override
  State<MainNavBarPage> createState() => _MainNavBarPageState();
}

class _MainNavBarPageState extends State<MainNavBarPage> {
  List<Widget> pages = [CatsPage(), HistoryPage()];
  int pageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        selectedIndex: pageIndex,
        onDestinationSelected: (index) {
          pageIndex = index;
          setState(() {});
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),
          NavigationDestination(icon: Icon(Icons.history), label: "History"),
        ],
      ),
      body: pages[pageIndex],
    );
  }
}
