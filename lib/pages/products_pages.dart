import 'package:flutter/material.dart';
import 'package:rest_api_session_1/models/product_model.dart';
import 'package:rest_api_session_1/services/product_service.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder(
          future: getAllProducts(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List<ProductModel> products = snapshot.data!;
              return ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Image.network(products[index].image),
                    title: Text(products[index].title),
                    subtitle: Text(products[index].description),
                    trailing: Text(products[index].price.toString()),
                  );
                },
              );
            } else if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else {
              return Text("Error");
            }
          },
        ),
      ),
    );
  }
}
