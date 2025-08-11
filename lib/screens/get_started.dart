import 'package:easy_localization/easy_localization.dart';
import 'package:evently/cache.dart';
import 'package:evently/core/theme_provider.dart';
import 'package:evently/screens/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class GetStarted extends StatefulWidget {
  static const String routeName = "get_started";
  const GetStarted({super.key});

  @override
  State<GetStarted> createState() => _GetStartedState();
}

class _GetStartedState extends State<GetStarted> {
  List<bool> isSelected1=[true,false];
  List<bool> isSelected2=[true,false];

  @override
  void initState() {
    super.initState();
    Cache.write("first", false);
  }

  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ThemeProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8.h,
            children: [
              Image.asset("assets/images/logo2.png"),
              Image.asset("assets/images/get_started.png"),
              Text(
                "get_started_title".tr(),
                style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold,color: provider.colors.primary),
              ),
              Text(
                "get_started_body".tr(),
                style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w500,color: provider.colors.secondry),
              ),
              Row(
                children: [
                  Text(
                    "Language".tr(),
                    style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.w500,color: provider.colors.primary)
                  ),
                  Spacer(),
                  ToggleButtons(
                    isSelected: isSelected1,
                    onPressed: (index) {
                      isSelected1[index]=true;
                      if(index==0){
                        context.setLocale(Locale('en'));
                        isSelected1[1]=false;
                      }
                      else{
                        context.setLocale(Locale('ar'));
                        isSelected1[0]=false;
                      }
                      setState(() {
                        
                      });
                    },
                    children: [
                      Image.asset(
                        "assets/icons/en.png",
                        fit: BoxFit.cover,
                      ),
                      Image.asset(
                        "assets/icons/ar.png",
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  Text("Theme".tr(), style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.w500,color: provider.colors.primary)),
                  Spacer(),
                  ToggleButtons(
                    isSelected: isSelected2,
                    onPressed: (index) {
                      isSelected2[index]=true;
                      if(index==0){
                        isSelected2[1]=false;
                      }
                      else{
                        isSelected2[0]=false;
                      }
                      provider.toggleTheme();
                      setState(() {
                        
                      });
                    },
                    children: [
                      Icon(Icons.light_mode_outlined),
                      Icon(Icons.mode_night_rounded)
                    ],
                  ),
                
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, Onboarding.routeName);
                },
                child: Text("Let’s Start"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
