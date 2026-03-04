import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key, required this.selectScreen});

  final void Function(String value) selectScreen;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            padding: EdgeInsetsGeometry.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primaryContainer,
                  Theme.of(context).colorScheme.primaryContainer.withAlpha(180),
                ],
                begin: Alignment.topLeft,
                end: Alignment.topRight,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.fastfood,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
                SizedBox(width: 18),
                Text(
                  'Cooking up!',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.restaurant,
            size: 26,
            color: Theme.of(context).colorScheme.primary,),
            title: Text('Meals',style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              color: Colors.white,
            ),),
            onTap: (){
              selectScreen('Meals');
            },
          ),
           ListTile(
            leading: Icon(Icons.settings,
            size: 26,
            color: Theme.of(context).colorScheme.primary,),
            title: Text('Filters',style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              color: Colors.white,
            ),),
            onTap: (){
              selectScreen('Filters');
            },
          )
        ],
      ),
    );
  }
}
