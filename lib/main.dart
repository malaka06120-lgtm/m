import 'package:flutter/material.dart';
import 'package:meal_app2/screens/homescreen.dart';
import 'package:meal_app2/screens/meal_screen.dart';
void main(List<String> args) {
  runApp(myapp());
}
class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes:{
        "mealScreen":(context)=>MealScreen()
        
      } ,
      home: Homescreen(),
    );
  }
}
