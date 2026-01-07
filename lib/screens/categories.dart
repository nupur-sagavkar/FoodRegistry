import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/models/category.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/widgets/category_grid_item.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key, required this.availableMeals});

  final List<Meal> availableMeals;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController //built-in class in flutter
  _animationController; //variable which will get value as soon as it will be used for the first time
  // not immediately when a class is created
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,

      ///this will fire the animation once per frame, 60 times per second
      duration: Duration(milliseconds: 300),
      lowerBound: 0,
      upperBound:
          1, //the lowerbound and upperbound values will decide between which values flutter will animate
      //0 and 1 are default values
    );
    //to start the animation
    _animationController.forward();
  }

  //calling the dispose method to avoid memory overflow, by deleting the method once the widget gets removed
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectCategory(BuildContext context, Category category) {
    final filteredMeals = widget.availableMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) =>
            MealsScreen(title: category.title, meals: filteredMeals),
      ),
    );
  }

  @override
  Widget build(context) {
    return AnimatedBuilder(
      animation: _animationController,
      child: GridView(
        padding: EdgeInsets.all(24),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        children: [
          for (final category in availableCategories)
            CategoryGridItem(
              category: category,
              onSelectCategory: () {
                _selectCategory(context, category);
              },
            ),
        ],
      ), //we can set any widget that needs as an output of animated content but not be animated itself here as child
      builder: (context, child) => Padding(
        padding: EdgeInsets.only(top: 150 - _animationController.value * 150),
        child: child,
      ),
    );
  }
}
