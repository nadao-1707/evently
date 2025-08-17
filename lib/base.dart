import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/task_model.dart';
import 'package:flutter/material.dart';

abstract class BaseConnector {}

class BaseViewModel<T extends BaseConnector> extends ChangeNotifier {
  T? connector;

  CollectionReference<TaskModel> getTasksCollection() {
    return FirebaseFirestore.instance
        .collection("tasks")
        .withConverter(
          fromFirestore: (snapshot, options) {
            return TaskModel.fromJson(snapshot.data()!);
          },
          toFirestore: (value, options) {
            return value.toJson();
          },
        );
  }
}

abstract class BaseView<T extends StatefulWidget, VM extends BaseViewModel>
    extends State<T>
    implements BaseConnector {
  late VM viewModel;

  VM initViewModel();

  @override
  void initState() {
    super.initState();
    viewModel = initViewModel();
  }
}
