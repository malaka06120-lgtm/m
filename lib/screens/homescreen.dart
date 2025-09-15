import 'package:flutter/material.dart';
import 'package:meal_app2/data.dart';
import 'package:meal_app2/styles.dart';
import 'package:meal_app2/widgets/category_item.dart';
class Homescreen extends StatelessWidget {
   Homescreen({super.key});
List<String> names = ["pasta","indian","chinese","italian","japanese"];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("Meal App"),

      ),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryItem(category: categories[index],);
        },
        
      ),
    );
  }
}