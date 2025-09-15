import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Text("research");
    /*It’s a widget in Flutter that creates a grid (rows and columns) using the builder pattern.
The main advantage is that it builds items lazily (on demand), instead of creating them all at once like GridView.count.
Best when you have a large or dynamic list of items.

Gives you full control over the number of columns, spacing, and aspect ratio.

Efficient for performance (doesn’t render everything at once).
*structure
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3, // 3 columns
    crossAxisSpacing: 5,
    mainAxisSpacing: 5,
  ),
  itemCount: images.length,
  itemBuilder: (context, index) {
    return Image.network(images[index]);
  },
)

    */ 
  }
}