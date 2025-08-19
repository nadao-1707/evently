import 'package:easy_localization/easy_localization.dart';
import 'package:evently/base.dart';
import 'package:evently/cards/event_card/event_card.dart';
import 'package:evently/core/theme_provider.dart';
import 'package:evently/core/theming.dart';
import 'package:evently/tabs/home_tab/home_tab_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:evently/firebase/user_provider.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends BaseView<HomeTab, HomeTabViewModel>
    implements HomeTabConnector {
  List<String> items = [
    "all",
    "exhibition",
    "sport",
    "birthday",
    "meeting",
    "gaming",
    "eating",
    "holiday",
    "workshop",
    "bookclub",
  ];

  String language = "EN";
  String theme = "Light";

  @override
  void initState() {
    super.initState();
    viewModel.connector = this;
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ThemeProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    return ChangeNotifierProvider(
      create: (context) => viewModel,
      child: Column(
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
                          userProvider.userModel?.name ?? '',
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
                      child: IconButton(
                        icon: Icon(
                          theme == "Light"
                              ? Icons.light_mode_outlined
                              : Icons.nights_stay_outlined,
                        ),
                        color: lightColors.background,
                        onPressed: () {
                          toggleTheme(provider);
                        },
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        toggleLanguage();
                      },
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          lightColors.background,
                        ),
                      ),
                      child: Text(
                        language,
                        style: TextStyle(
                          color: lightColors.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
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
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 8.h,
                          ),
                          backgroundColor: viewModel.selected == index
                              ? lightColors.background
                              : lightColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(38.r),
                            side: BorderSide(color: lightColors.background),
                          ),
                        ),
                        onPressed: () {
                          viewModel.changeCategory(index);
                        },
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 8.w),
                              child: Icon(
                                Icons.menu_book_outlined,
                                size: 22.r,
                                color: viewModel.selected == index
                                    ? lightColors.primary
                                    : lightColors.background,
                              ),
                            ),
                            Text(
                              items[index],
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: viewModel.selected == index
                                    ? lightColors.primary
                                    : lightColors.background,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    itemCount: 10,
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: 10.w);
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder(
              stream: viewModel.getUserTasksCollectionByCategory(
                items[viewModel.selected],
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Something went wrong'));
                }

                var tasks = snapshot.data ?? [];

                if (tasks.isEmpty) {
                  return Center(child: Text('No tasks found.'));
                }

                return ListView.separated(
                  padding: EdgeInsets.all(16.r),
                  itemBuilder: (context, index) {
                    return EventCard(task: tasks[index]);
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  itemCount: tasks.length,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  HomeTabViewModel initViewModel() {
    return HomeTabViewModel();
  }

  @override
  toggleLanguage() {
    if (language == "EN") {
      language = "AR";
      context.setLocale(Locale('ar'));
    } else {
      language = "EN";
      context.setLocale(Locale('en'));
    }
    setState(() {});
  }

  @override
  toggleTheme(provider) {
    if (theme == "Ligth") {
      theme = "Dark";
    } else {
      theme = "Light";
    }
    setState(() {});
    provider.toggleTheme();
  }
  
}
