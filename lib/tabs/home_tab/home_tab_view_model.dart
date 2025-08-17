import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/base.dart';
import 'package:evently/models/task_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeTabConnector extends BaseConnector {}

class HomeTabViewModel extends BaseViewModel<HomeTabConnector> {
  Stream<List<TaskModel>> getUserTasksCollectionByCategory(String category) {
    if (category == "all") {
      return FirebaseFirestore.instance
          .collection("tasks")
          .where("uid", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
          .withConverter<TaskModel>(
            fromFirestore: (snapshot, _) =>
                TaskModel.fromJson(snapshot.data()!),
            toFirestore: (task, _) => task.toJson(),
          )
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
    } else {
      return FirebaseFirestore.instance
          .collection("tasks")
          .where("uid", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
          .where("category", isEqualTo: category)
          .withConverter<TaskModel>(
            fromFirestore: (snapshot, _) =>
                TaskModel.fromJson(snapshot.data()!),
            toFirestore: (task, _) => task.toJson(),
          )
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
    }
  }
}
