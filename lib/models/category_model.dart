import 'dart:ui';

class CategoryModel{

  String name;
  String id;
  String image;
  Color color;

  CategoryModel({required this.name,required  this.id,required  this.image,required  this.color});

  getCategory(){
    [
      CategoryModel(name: "Business", id: "business", image: "", color: Color(0xFF)),
      CategoryModel(name: "Entertainment", id: "entertainment", image: "", color: Color(0xFF)),
      CategoryModel(name: "General", id: "general", image: "", color: Color(0xFF)),
      CategoryModel(name: "Health", id: "health", image: "", color: Color(0xFF)),
      CategoryModel(name: "Science", id: "science", image: "", color: Color(0xFF)),
      CategoryModel(name: "Sports", id: "sports", image: "", color: Color(0xFF)),
    ];
  }
}