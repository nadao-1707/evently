import 'package:evently/core/theming.dart';
import 'package:evently/tabs/favourite_tab.dart';
import 'package:evently/tabs/home_tab.dart';
import 'package:evently/tabs/map_tab.dart';
import 'package:evently/tabs/profile_tab.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  static const String routeName = "home";
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;

  List<Widget> tabs = [HomeTab(), MapTab(), FavouriteTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        fixedColor: lightColors.buttons,
        backgroundColor: lightColors.primary,
        unselectedItemColor: lightColors.buttons,
        items: [
          BottomNavigationBarItem(
            icon: Icon(currentIndex == 0 ? Icons.home : Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              currentIndex == 1
                  ? Icons.location_on
                  : Icons.location_on_outlined,
            ),
            label: "Map",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              currentIndex == 2
                  ? Icons.favorite_rounded
                  : Icons.favorite_outline_rounded,
            ),
            label: "Love",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              currentIndex == 3 ? Icons.person : Icons.person_outline_outlined,
            ),
            label: "Profile",
          ),
        ],
        onTap: (value) {
          currentIndex = value;
          setState(() {});
        },
      ),
      body: tabs[currentIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(35),
          side: BorderSide(width: 3,color: lightColors.background)
        ),
        backgroundColor: lightColors.primary,
        child: Icon(Icons.add,color: lightColors.buttons,size: 35 ,),

      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
