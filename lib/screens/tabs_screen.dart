import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/favorite_provider.dart';
import 'package:meals_app/screens/categories.dart';
import 'package:meals_app/screens/filters.dart';
import 'package:meals_app/screens/meals.dart';
import 'package:meals_app/widgets/main_drawer.dart';
import 'package:meals_app/providers/meals_provider.dart';
import 'package:meals_app/providers/filters_provider.dart';


const Map<Filter,bool> kInitialValues = {
    Filter.glutenFree : false,
    Filter.lactoseFree : false,
    Filter.vegan:false,
    Filter.vegetarian: false
  };

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int selectedPageIndex = 0;

  void showmessage(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge!.copyWith(color: Colors.white),
        ),

        backgroundColor: Colors.black12,
      ),
    );
  }

  void _setScreen(String value) async{
    Navigator.of(context).pop();
    if (value == 'Filters') {
      await Navigator.of(
        context,
      ).push<Map<Filter,bool>>(MaterialPageRoute(builder: (ctx) => Filters()));
    } 
    
  }

  void selectPage(int index) {
    setState(() {
      selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    
    final avaliableMeals = ref.watch(filteredMealsProvider);

    Widget activeScreen = CategoriesScreen(avaliableMeals: avaliableMeals);
    String activeScreenTitle = 'Categories';

    if (selectedPageIndex == 1) {
      final favoritemeal = ref.watch(favoritemealprovider);
      activeScreen = MealsScreen(
        meals: favoritemeal,
      );
      activeScreenTitle = 'Favorites';
    }

    return Scaffold(
      appBar: AppBar(title: Text(activeScreenTitle)),
      body: activeScreen,
      drawer: MainDrawer(selectScreen: _setScreen),
      bottomNavigationBar: BottomNavigationBar(
        onTap: selectPage,
        currentIndex: selectedPageIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
      ),
    );
  }
}
