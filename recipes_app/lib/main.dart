import 'package:flutter/material.dart';
import 'package:recipes_app/header.dart';
import 'package:recipes_app/recipes_slider.dart';
import 'package:recipes_app/searchbar.dart';
import 'package:recipes_app/categories.dart';
import 'package:recipes_app/slider.dart';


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
                DishesSlider(),
                NewRecipesSlider(),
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
