import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/meals_provider.dart';

enum Filter { glutenFree, lactoseFree, vegetarian, vegan }

class FiltersProvider extends StateNotifier<Map<Filter, bool>> {
  FiltersProvider()
    : super({
        Filter.glutenFree: false,
        Filter.lactoseFree: false,
        Filter.vegetarian: false,
        Filter.vegan: false,
      });

  void setFilter(Filter filter, bool check) {
    state = {...state, filter: check};
  }

  void setFilters(Map<Filter,bool> selectedFilters){
    state = selectedFilters;
  }
}


final filterProvider =
    StateNotifierProvider<FiltersProvider, Map<Filter, bool>>(
      (ref) => FiltersProvider(),
    );

final filteredMealsProvider = Provider((ref){
  final meals = ref.watch(mealsProvider);
  final selectedFilters = ref.watch(filterProvider);

  return meals.where((meal){
      if(selectedFilters[Filter.glutenFree]! && !meal.isGlutenFree){
        return false;
      }

      if(selectedFilters[Filter.lactoseFree]! && !meal.isLactoseFree){
        return false;
      }

      if(selectedFilters[Filter.vegan]! && !meal.isVegan){
        return false;
      }

      if(selectedFilters[Filter.vegetarian]! && !meal.isVegetarian){
        return false;
      }
      return true;
    }).toList();
});
