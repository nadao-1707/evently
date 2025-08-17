import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/task_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseManager {
  static logout(Function onSuccess, Function onFail) async {
    try {
      await FirebaseAuth.instance.signOut();

      onSuccess();
    } on FirebaseAuthException catch (e) {
      onFail('Logout failed: ${e.code}');
    } catch (e) {
      onFail('Unexpected error occurred: $e');
    }
  }

  // Tasks
  
  static Stream<List<TaskModel>> getUserFavTasksCollection() {
    return FirebaseFirestore.instance
        .collection("tasks")
        .where("uid", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .where("isFav", isEqualTo: true)
        .withConverter<TaskModel>(
          fromFirestore: (snapshot, _) => TaskModel.fromJson(snapshot.data()!),
          toFirestore: (task, _) => task.toJson(),
        )
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  static changeFav(String title, bool state) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection("tasks")
        .where("uid", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .where("title", isEqualTo: title)
        .get();
    for (var doc in querySnapshot.docs) {
      await doc.reference.update({"isFav": state});
    }
  }

  
}
