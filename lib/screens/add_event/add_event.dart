import 'package:easy_localization/easy_localization.dart';
import 'package:evently/base.dart';
import 'package:evently/core/theming.dart';
import 'package:evently/models/task_model.dart';
import 'package:evently/screens/add_event/add_event_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddEvent extends StatefulWidget {
  static const String routeName = "addEvent";
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends BaseView<AddEvent,AddEventViewModel> implements AddEventConnector {
  List<String> items = [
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
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  TaskModel? originalTask;

  TextStyle textStyle(Color color) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 16.sp,
      color: color,
    );
  }

  @override
  initState(){
    super.initState();
    viewModel.connector=this;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      var taskData = ModalRoute.of(context)?.settings.arguments;
      if (taskData != null) {
        originalTask = taskData as TaskModel;
        titleController.text = originalTask!.title;
        descriptionController.text = originalTask!.description;
        selectedDate = originalTask!.date;
        selectedTime = originalTask!.time;
        for (int i = 0; i < items.length; i++) {
          if (items[i] == originalTask!.category.toLowerCase()) {
            viewModel.selected = i;
          }
        }
        setState(() {});
      }
    });
  }

  @override
  selectDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 356 * 3)),
    );
    if (date != null) {
      selectedDate = date;
      setState(() {});
    }
  }

  @override
  selectTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) {
      selectedTime = time;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => viewModel,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: lightColors.primary, size: 26.r),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            'Create Event',
            style: TextStyle(
              color: lightColors.primary,
              fontSize: 22.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(16.r),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16.h,
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(16.r),
                  child: Image.asset("assets/images/${items[viewModel.selected]}.png"),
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
                              ? lightColors.primary
                              : lightColors.background,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(38.r),
                            side: BorderSide(color: lightColors.primary),
                          ),
                        ),
                        onPressed: () {
                          viewModel.changeSelected(index);
                        },
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 8.w),
                              child: Icon(
                                Icons.menu_book_outlined,
                                size: 22.r,
                                color: viewModel.selected == index
                                    ? lightColors.background
                                    : lightColors.primary,
                              ),
                            ),
                            Text(
                              items[index],
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: viewModel.selected == index
                                    ? lightColors.background
                                    : lightColors.primary,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    itemCount: 9,
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: 10.w);
                    },
                  ),
                ),
                Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 16.h,
                    children: [
                      Text("Title", style: textStyle(lightColors.secondry)),
                      TextFormField(
                        controller: titleController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "you have to add a title";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.edit_square),
                          hintText: "Event Title",
                        ),
                      ),
                      Text("Description", style: textStyle(lightColors.secondry)),
                      TextFormField(
                        controller: descriptionController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "you have to add a description";
                          }
                          return null;
                        },
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: "Event Description",
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.calendar_month_outlined),
                          SizedBox(width: 10.w),
                          Text(
                            "Event Date",
                            style: textStyle(lightColors.secondry),
                          ),
                          Spacer(),
                          GestureDetector(
                            child: Text(
                              DateFormat("dd/MM/yyyy").format(selectedDate),
                              style: textStyle(lightColors.primary),
                            ),
                            onTap: () {
                              selectDate();
                            },
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.access_time_rounded),
                          SizedBox(width: 10.w),
                          Text(
                            "Event Time",
                            style: textStyle(lightColors.secondry),
                          ),
                          Spacer(),
                          GestureDetector(
                            child: Text(
                              selectedTime.format(context),
                              style: textStyle(lightColors.primary),
                            ),
                            onTap: () {
                              selectTime();
                            },
                          ),
                        ],
                      ),
                      Text("Location", style: textStyle(lightColors.secondry)),
                      Container(
                        height: 62.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: lightColors.primary),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                  color: lightColors.primary,
                                ),
                                padding: EdgeInsets.all(12),
                                child: Icon(
                                  Icons.location_searching_outlined,
                                  color: lightColors.background,
                                ),
                              ),
                            ),
                            Text(
                              "Choose Event Location",
                              style: textStyle(lightColors.primary),
                            ),
                            Spacer(),
                            Padding(
                              padding: EdgeInsets.only(right: 12),
                              child: Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: lightColors.primary,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            TaskModel newTask = TaskModel(
                              time: selectedTime,
                              description: descriptionController.text,
                              date: selectedDate,
                              title: titleController.text,
                              category: items[viewModel.selected],
                            );
                            viewModel.addOrUpdate(originalTask, newTask);
                            Navigator.pop(context);
                          }
                        },
                        child: Text("Add Event"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  @override
  AddEventViewModel initViewModel() {
    return AddEventViewModel();
  }
}
