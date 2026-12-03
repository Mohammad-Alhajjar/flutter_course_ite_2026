import 'package:meta/meta.dart';
import 'dart:convert';

class CatModel {
    final String name;
    final int age;
    final String image;
    final String id;

    CatModel({
        required this.name,
        required this.age,
        required this.image,
        required this.id,
    });

    CatModel copyWith({
        String? name,
        int? age,
        String? image,
        String? id,
    }) => 
        CatModel(
            name: name ?? this.name,
            age: age ?? this.age,
            image: image ?? this.image,
            id: id ?? this.id,
        );

    factory CatModel.fromJson(String str) => CatModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory CatModel.fromMap(Map<String, dynamic> json) => CatModel(
        name: json["name"],
        age: json["age"],
        image: json["image"],
        id: json["id"],
    );

    Map<String, dynamic> toMap() => {
        "name": name,
        "age": age,
        "image": image,
        "id": id,
    };
}
