import 'package:evently/base.dart';
import 'package:evently/cards/event_card/event_card.dart';
import 'package:evently/core/theming.dart';
import 'package:evently/tabs/favourite_tab/favourite_tab_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouriteTab extends StatefulWidget {
  const FavouriteTab({super.key});

  @override
  State<FavouriteTab> createState() => _FavouriteTabState();
}

class _FavouriteTabState extends BaseView<FavouriteTab,FavouriteTabViewModel> implements FavouriteConnector {
  TextEditingController searchController = TextEditingController();
  String query = "";

  @override
  void initState() {
    super.initState();
    searchController.addListener(() {
      query = searchController.text;
      setState(() {});
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(left: 16, right: 16, top: 16),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                prefixIconColor: lightColors.primary,
                hintText: "Search for Event",
                hintStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: lightColors.primary,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: lightColors.primary),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: lightColors.primary),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: lightColors.primary),
                ),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder(
              stream: viewModel.getUserFavTasksCollection(),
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

                var filteredTasks = tasks.where((element) {
                  return element.title.toLowerCase().contains(query) ||
                      element.description.toLowerCase().contains(query);
                }).toList();

                return ListView.separated(
                  padding: EdgeInsets.all(16.r),
                  itemBuilder: (context, index) {
                    return EventCard(task: filteredTasks[index]);
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  itemCount: filteredTasks.length,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
  @override
  FavouriteTabViewModel initViewModel() {
    return FavouriteTabViewModel();
  }
}
