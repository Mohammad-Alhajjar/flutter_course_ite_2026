import 'package:flutter/material.dart';
import 'package:rest_api_final/models/cat_model.dart';

class CatDetailsPage extends StatelessWidget {
  const CatDetailsPage({super.key, required this.cat});
  final CatModel cat;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SizedBox(
          width: 400,
          height: 500,
          child: Card(
            child: Column(
              children: [
                Image.network(cat.image),
                Text("name: ${cat.name}"),
                Text("age: ${cat.age}"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
