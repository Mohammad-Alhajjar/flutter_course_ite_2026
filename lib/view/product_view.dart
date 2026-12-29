// ignore_for_file: invalid_use_of_protected_member
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';

import '../controllers/product_controller.dart';
import '../model/product_model.dart';

class ProductView extends StatelessWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    ProductController controller = Get.put(ProductController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Products"),
        actions: [
          IconButton(
            onPressed: () {
              showAddProductDialog(context, controller);
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else if (controller.message.value.isNotEmpty) {
          return Center(child: Text(controller.message.value));
        } else if (controller.products.value.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("No Data"),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    controller.getAllProducts();
                  },
                  child: Text("Refreash"),
                ),
              ],
            ),
          );
        } else {
          return ListView.builder(
            itemCount: controller.products.value.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: CachedNetworkImage(
                  imageUrl: controller.products.value[index].thumbnail,
                  placeholder: (context, url) => CircularProgressIndicator(),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),

                title: Text(controller.products.value[index].title),
                subtitle: Text(controller.products.value[index].description),
                trailing: CircleAvatar(
                  child: Text(controller.products.value[index].id.toString()),
                ),
              );
            },
          );
        }
      }),
    );
  }

  void showAddProductDialog(
    BuildContext context,
    ProductController controller,
  ) {
    var titleController = TextEditingController();
    var descriptionController = TextEditingController();
    var thumbnailController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add New Product"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(labelText: "Title"),
                ),
                TextField(
                  controller: descriptionController,
                  decoration: InputDecoration(labelText: "Description"),
                ),
                TextField(
                  controller: thumbnailController,
                  decoration: InputDecoration(labelText: "Thumbnail URL"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isEmpty ||
                    descriptionController.text.isEmpty ||
                    thumbnailController.text.isEmpty) {
                  return;
                }
                controller.createNewProduct(
                  newProductData: ProductModel(
                    title: titleController.text,
                    description: descriptionController.text,
                    thumbnail: thumbnailController.text,
                  ),
                );
                Navigator.pop(context);
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }
}
