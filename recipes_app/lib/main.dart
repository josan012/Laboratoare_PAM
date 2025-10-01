import 'package:flutter/material.dart';
import 'package:recipes_app/header.dart';
import 'package:recipes_app/recipe.dart';
import 'package:recipes_app/searchbar.dart';
import 'package:recipes_app/categories.dart';
import 'package:recipes_app/slider.dart';
import 'package:recipes_app/dish.dart';

import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipes App',
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Map<String, dynamic>> recipes = [];
  List<Map<String, dynamic>> newRecipes = [];

  @override
  void initState() {
    super.initState();
    _loadJsonData();
  }

  Future<void> _loadJsonData() async {
    final String recipesJson = await rootBundle.loadString(
      'assets/data/recipes.json',
    );
    final List<dynamic> recipesData = jsonDecode(recipesJson);
    final String newRecipesJson = await rootBundle.loadString(
      'assets/data/new-recipes.json',
    );
    final List<dynamic> newRecipesData = jsonDecode(newRecipesJson);

    setState(() {
      recipes = recipesData.cast<Map<String, dynamic>>();
      newRecipes = newRecipesData.cast<Map<String, dynamic>>();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: true,
        child: SingleChildScrollView(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Header(),
                SearchAndFilterBar(),
                CategoryFilterBar(),
                SizedBox(height: 40.0),
                // Dish(
                //   name: "Carlos",
                //   imageUrl: "assets/images/miquel.png",
                //   rating: 4.3,
                //   time: 20,
                // ),
                DishesSlider()
                // Recipe(
                //   name: "James",
                //   imageUrl: "assets/images/james.jpg",
                //   authorPicture: "assets/images/pilaf.png",
                //   authorFullname: "James James",
                //   rating: 5.0,
                //   time: 20,
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
