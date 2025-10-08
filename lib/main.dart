import 'package:flutter/material.dart';
import 'details_screen.dart';

// Recipe model
class Recipe {
  final String title;
  final String ingredients;
  final String instructions;

  // Constructor
  Recipe({required this.title, required this.ingredients, required this.instructions});
}

class HomeScreen extends StatelessWidget {
  final List<Recipe> recipes = [
    Recipe(
      title: 'Honey Garlic Chicken',
      ingredients: 'Chicken, honey, garlic, soy sauce, ginger',
      instructions: 'Mix honey, garlic, soy sauce, and ginger. Marinate chicken. Bake until cooked.',
    ),
    Recipe(
      title: 'Beef Fried Rice',
      ingredients: 'Beef, rice, soy sauce, peas, carrots',
      instructions: 'Cook beef. Add vegetables and rice. Stir in soy sauce.',
    ),
    Recipe(
      title: 'Lobster Roll',
      ingredients: 'Lobster, butter, lemon juice, French rolls',
      instructions: 'Mix lobster with butter and lemon juice. Serve in French rolls.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Recipe Book')),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return ListTile(
            title: Text(recipe.title),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsScreen(recipe: recipe),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Book',
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      home: HomeScreen(),
    );
  }
}       