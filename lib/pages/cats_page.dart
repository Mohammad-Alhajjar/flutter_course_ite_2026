import 'package:flutter/material.dart';
import 'package:rest_api_final/models/cat_model.dart';
import 'package:rest_api_final/pages/cat_details_page.dart';
import 'package:rest_api_final/services/cat_service.dart';

class CatsPage extends StatefulWidget {
  const CatsPage({super.key});

  @override
  State<CatsPage> createState() => _CatsPageState();
}

class _CatsPageState extends State<CatsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          bool isCatCreated = await createCat(
            newCat: CatModel(
              name: "Leo",
              age: 3,
              image:
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQi8IvNuKwRk1mSs_w7M4tRhcCYa4SqHw-tyTKsuhIelQxCgdYgKd1UbA&s=10",
              id: "-1010",
            ),
          );
          if (isCatCreated) {
            setState(() {});
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Failed to create new cat ...")),
            );
          }
        },
        child: Icon(Icons.add),
      ),
      body: Center(
        child: FutureBuilder(
          future: getAllCats(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List<CatModel> cats = snapshot.data!;
              return ListView.builder(
                itemCount: cats.length,
                itemBuilder: (context, index) {
                  //  CatModel cat = snapshot.data![index];
                  return ListTile(
                    onTap: () {
                      print(index);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CatDetailsPage(cat: cats[index]),
                        ),
                      );
                    },
                    leading: Image.network(cats[index].image),
                    title: Text(cats[index].name),
                    subtitle: Text("Age: ${cats[index].age}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () async {
                            bool isDeleted = await deleteCat(
                              deletedCatId: cats[index].id,
                            );
                            if (isDeleted) {
                              setState(() {});
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Failed to delete new cat ..."),
                                ),
                              );
                            }
                          },
                          icon: Icon(Icons.delete, color: Colors.red),
                        ),
                        IconButton(
                          onPressed: () async {
                            bool isUPadated = await updateCat(
                              updatedCat: cats[index].copyWith(
                                name: "upadate name cat",
                              ),
                            );
                            if (isUPadated) {
                              setState(() {});
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Failed to update new cat ..."),
                                ),
                              );
                            }
                          },
                          icon: Icon(Icons.edit, color: Colors.blue),
                        ),
                      ],
                    ),
                  );
                },
              );
            } else if (snapshot.connectionState == ConnectionState.waiting) {
              return LinearProgressIndicator();
            } else {
              return Text("Error, faild to fecth data ...");
            }
          },
        ),
      ),
    );
  }
}
