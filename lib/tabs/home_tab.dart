import 'package:evently/core/theming.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
          toolbarHeight: 174,
          backgroundColor: lightColors.primary,
          title: Column(
            spacing: 8,
            children: [
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome Back ✨",
                        style: TextStyle(
                          color: lightColors.background,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        "John Safwat",
                        style: TextStyle(
                          color: lightColors.background,
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.light_mode_outlined,
                      color: lightColors.background,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        lightColors.background,
                      ),
                    ),
                    child: Text(
                      "EN",
                      style: TextStyle(
                        color: lightColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 8.0),
                    child: Icon(
                      Icons.location_on_outlined,
                      color: lightColors.background,
                    ),
                  ),
                  Text(
                    "Cairo , Egypt",
                    style: TextStyle(
                      color: lightColors.background,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              ElevatedButton(onPressed: (){}, child: Row(
                children: [
                  
                ],
              ))
            ],
          ),
        ),
      ],
    );
  }
}
