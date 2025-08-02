import 'package:evently/core/theming.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          toolbarHeight: 156,
          backgroundColor: lightColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(64)),
          ),
          title: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(64),
                    bottomLeft: Radius.circular(64),
                    bottomRight: Radius.circular(64),
                  ),
                ),
                child: Image.asset(
                  "assets/images/route.png",
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 16,),
              Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "John Safwat",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: lightColors.background,
                    ),
                  ),
                  Text("johnsafwat.route@gmail.com",style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: lightColors.background,
                      
                    ),overflow: TextOverflow.visible,maxLines: 2,),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16,vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Text("Language",style:TextStyle(
                fontSize: 20,
                color: lightColors.secondry,
                fontWeight: FontWeight.bold
              ) ,), 
              
              Text("Theme",style:TextStyle(
                fontSize: 20,
                color: lightColors.secondry,
                fontWeight: FontWeight.bold
              ) ,),
            ],
          ),
        )
      ],
    );
  }
}
