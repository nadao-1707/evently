import 'package:easy_localization/easy_localization.dart';
import 'package:evently/base.dart';
import 'package:evently/core/theme_provider.dart';
import 'package:evently/core/theming.dart';
import 'package:evently/screens/login/login.dart';
import 'package:evently/tabs/profile_tab/profile_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:evently/firebase/user_provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends BaseView<ProfileTab,ProfileViewModel> implements ProfileConnecter {
  String selectedLanguage = "English";
  String selectedTheme = "Light";

  @override
  onFail(message) {
    return ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  onSuccess(provider) {
      provider.cleardata();
      Navigator.pushReplacementNamed(context, Login.routeName);
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ThemeProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    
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
              SizedBox(width: 16),
              Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userProvider.userModel?.name ?? '',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: lightColors.background,
                    ),
                  ),
                  Text(
                    userProvider.userModel?.email ?? '',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: lightColors.background,
                    ),
                    overflow: TextOverflow.visible,
                    maxLines: 2,
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Text(
                "Language",
                style: TextStyle(
                  fontSize: 20,
                  color: lightColors.secondry,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: lightColors.primary),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedLanguage,
                    icon: Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: Icon(
                        Icons.arrow_drop_down,
                        color: lightColors.primary,
                      ),
                    ),
                    style: TextStyle(
                      color: lightColors.primary,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    items: ["English", "Arabic"].map((String language) {
                      return DropdownMenuItem<String>(
                        value: language,
                        child: Padding(
                          padding: EdgeInsetsGeometry.only(left: 16.w),
                          child: Text(language),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      selectedLanguage = value!;
                      setState(() {});
                      if (selectedLanguage == "English") {
                        context.setLocale(Locale('en'));
                      } else {
                        context.setLocale(Locale('ar'));
                      }
                    },
                  ),
                ),
              ),
              Text(
                "Theme",
                style: TextStyle(
                  fontSize: 20,
                  color: lightColors.secondry,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: lightColors.primary),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    icon: Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: Icon(
                        Icons.arrow_drop_down,
                        color: lightColors.primary,
                      ),
                    ),
                    value: selectedTheme,
                    style: TextStyle(
                      color: lightColors.primary,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    items: ["Light", "Dark"].map((String theme) {
                      return DropdownMenuItem<String>(
                        value: theme,
                        child: Padding(
                          padding: EdgeInsets.only(left: 16.w),
                          child: Text(theme),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      selectedTheme = value!;
                      setState(() {});
                      provider.toggleTheme();
                    },
                  ),
                ),
              ),
              SizedBox(height: 246.h),
              ElevatedButton(
                onPressed: () {
                  viewModel.logout();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: lightColors.warning,
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Icon(Icons.logout, size: 24),
                    ),
                    Text(
                      "Logout",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  @override
  ProfileViewModel initViewModel() {
    return ProfileViewModel();
  }
}
