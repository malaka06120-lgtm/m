import 'package:flutter/material.dart';
import 'package:meal_app2/model/category.dart';
import 'package:meal_app2/model/meal.dart';
import 'package:meal_app2/styles.dart' show AppStyles;
class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.category,});
final Category category ;

  @override
  Widget build(BuildContext context) {
    return  Padding(
            padding: const EdgeInsets.all(15.0),
            child: ClipRRect(
             borderRadius: BorderRadius.circular(30),
              child: InkWell(
                onTap: (){
                  Navigator.pushNamed(context,"mealScreen",arguments: {
                    "name":category.name,
                    "id":category.id,
                    
                  });
                },
                child: Container(
                  alignment: Alignment.bottomCenter,
                  width: double.infinity,
                  height: 200,
                  child: Container(
                    alignment: Alignment.bottomCenter,
                    width: double.infinity,
                    height: 50,
                    color: Colors.black54,
                    child: Text(category.name,style:AppStyles.textstyle30)),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.fill,
                      image: AssetImage(category.image)),
                  ),
                ),
              ),
            ),
          );
  }
}