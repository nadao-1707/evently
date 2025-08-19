// ignore_for_file: must_be_immutable

import 'package:easy_localization/easy_localization.dart';
import 'package:evently/base.dart';
import 'package:evently/cards/event_card/event_card_view_model.dart';
import 'package:evently/core/theming.dart';
import 'package:evently/models/task_model.dart';
import 'package:evently/screens/add_event/add_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EventCard extends StatefulWidget {
  TaskModel task;
  EventCard({super.key, required this.task});

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends BaseView<EventCard, EventCardViewModel>
    implements EventCardConnector {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AddEvent.routeName,
          arguments: widget.task,
        );
      },
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16.r),
            child: Image.asset("assets/images/${widget.task.category}.png"),
          ),
          Positioned(
            top: 8.h,
            left: 8.w,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: lightColors.background,
              ),
              width: 42.w,
              height: 50.h,
              child: Column(
                children: [
                  Text(
                    widget.task.date.day.toString(),
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: lightColors.primary,
                    ),
                  ),
                  Text(
                    DateFormat.MMM().format(widget.task.date),
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: lightColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 8.h,
            left: 8.w,
            right: 8.w,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: lightColors.background,
              ),
              height: 40.h,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      widget.task.title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(
                        widget.task.isFav
                            ? Icons.favorite_rounded
                            : Icons.favorite_outline_rounded,
                      ),
                      onPressed: () {
                        widget.task.isFav = !widget.task.isFav;
                        setState(() {});
                        viewModel.changeFav(
                          widget.task.title,
                          widget.task.isFav,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  EventCardViewModel initViewModel() {
    return EventCardViewModel();
  }
}
