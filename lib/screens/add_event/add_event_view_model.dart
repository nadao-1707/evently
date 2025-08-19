import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/base.dart';
import 'package:evently/models/task_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AddEventConnector extends BaseConnector {
  selectDate();
  selectTime();
}

class AddEventViewModel extends BaseViewModel<AddEventConnector> {
  int selected = 0;

  changeSelected(int index) {
    selected = index;
    notifyListeners();
  }

  addOrUpdate(TaskModel? originalTask, TaskModel newTask) {
    if (originalTask == null) {
      createEvent(newTask);
    } else {
      updateTask(originalTask, newTask);
    }
  }

  updateTask(TaskModel oldData, TaskModel newData) async {
    final instance = await FirebaseFirestore.instance
        .collection("tasks")
        .where("uid", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .where("title", isEqualTo: oldData.title)
        .where("description", isEqualTo: oldData.description)
        .where("isFav", isEqualTo: oldData.isFav)
        .get();
    for (var doc in instance.docs) {
      newData.uid = FirebaseAuth.instance.currentUser!.uid;
      await doc.reference.update(newData.toJson());
    }
  }

  createEvent(TaskModel task) {
    task.uid = FirebaseAuth.instance.currentUser!.uid;
    getTasksCollection().add(task);
  }
}
