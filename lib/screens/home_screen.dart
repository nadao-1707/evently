import 'package:evently/core/theme_provider.dart';
import 'package:evently/screens/add_event/add_event.dart';
import 'package:evently/tabs/favourite_tab/favourite_tab.dart';
import 'package:evently/tabs/home_tab/home_tab.dart';
import 'package:evently/tabs/map_tab.dart';
import 'package:evently/tabs/profile_tab/profile_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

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
    var provider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        fixedColor: provider.colors.buttons,
        backgroundColor: provider.colors.primary,
        unselectedItemColor: provider.colors.buttons,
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
        onPressed: () {
          Navigator.pushNamed(context, AddEvent.routeName);
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(34.r),
          side: BorderSide(width: 3, color: provider.colors.background),
        ),
        backgroundColor: provider.colors.primary,
        child: Icon(Icons.add, color: provider.colors.buttons, size: 34.r),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
