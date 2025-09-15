import 'package:flutter/material.dart';
import 'package:meal_app2/data.dart' show meals;
import 'package:meal_app2/model/meal.dart' show Meal;
class MealScreen extends StatelessWidget {
  const MealScreen({super.key});

  @override
  Widget build(BuildContext context) {
   var data= ModalRoute.of(context)!.settings.arguments as Map<String,dynamic>;
    List<Meal> mealsFilter = meals.where((value){
      return value.categoryNumber==data["id"];
    }).toList();
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
title: Text(data["name"]),
      ),
      body:ListView.builder(itemBuilder: (context,index){
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.only(topRight: Radius.circular(15)),
                child: Container(
                  width: double.infinity,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.teal,
                    
                  ),
                  child: Row(
                    children: [
                      Image.asset(mealsFilter[index].imageUrl),
                      SizedBox(width: 20,),
                      Text(data["title"]),
                    ],
                  )),
              ),
            ),
          ],
        );
      },itemCount:mealsFilter.length ,) ,
    );
  }
}