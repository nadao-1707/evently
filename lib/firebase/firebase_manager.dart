import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/task_model.dart';
import 'package:evently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseManager {
  // Users
  static signUp(
    UserModel user,
    String password,
    Function onSuccess,
    Function onFail,
  ) async {
    try {
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: user.email,
            password: password,
          );
      createUser(user, credential.user!.uid);
      onSuccess();
    } on FirebaseAuthException catch (e) {
      if (e.code == "weak-password") {
        onFail("The password provided is too weak");
      } else if (e.code == "email-already-in-use") {
        onFail("An account already exists with this email");
      }
    } catch (e) {
      onFail(e);
    }
  }

  static signIn(
    String email,
    String password,
    Function onSuccess,
    Function onFail,
  ) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      onSuccess();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        onFail('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        onFail('Wrong password provided.');
      } else {
        onFail('Authentication failed: ${e.code}');
      }
    } catch (e) {
      onFail('Unexpected error occurred + $e');
    }
  }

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

  static CollectionReference<UserModel> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection("users")
        .withConverter(
          fromFirestore: (snapshot, options) {
            return UserModel.fromJson(snapshot.data()!);
          },
          toFirestore: (value, options) {
            return value.toJson();
          },
        );
  }

  static createUser(UserModel user, String uid) async {
    var reference = await getUsersCollection().doc(uid).set(user);
    return reference;
  }

  static Future<UserModel?> readUser() async {
    DocumentSnapshot<UserModel> documentSnapshot = await getUsersCollection()
        .doc(uid)
        .get();
    return documentSnapshot.data();
  }

  static get uid => FirebaseAuth.instance.currentUser!.uid;

  // Tasks
  static CollectionReference<TaskModel> getTasksCollection() {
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

  static Stream<List<TaskModel>> getUserTasksCollection() {
    return FirebaseFirestore.instance
        .collection("tasks")
        .where("uid", isEqualTo: uid)
        .withConverter<TaskModel>(
          fromFirestore: (snapshot, _) => TaskModel.fromJson(snapshot.data()!),
          toFirestore: (task, _) => task.toJson(),
        )
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  static Stream<List<TaskModel>> getUserTasksCollectionByCategory(
    String category,
  ) {
    if (category == "all") {
      return FirebaseFirestore.instance
          .collection("tasks")
          .where("uid", isEqualTo: uid)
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
          .where("uid", isEqualTo: uid)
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

  static Stream<List<TaskModel>> getUserFavTasksCollection() {
    return FirebaseFirestore.instance
        .collection("tasks")
        .where("uid", isEqualTo: uid)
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
        .where("uid", isEqualTo: uid)
        .where("title", isEqualTo: title)
        .get();
    for (var doc in querySnapshot.docs) {
      await doc.reference.update({"isFav": state});
    }
  }

  static updateTask(TaskModel oldData, TaskModel newData) async {
    final instance = await FirebaseFirestore.instance
        .collection("tasks")
        .where("uid", isEqualTo: uid)
        .where("title", isEqualTo: oldData.title)
        .where("description", isEqualTo: oldData.description)
        .where("isFav", isEqualTo: oldData.isFav)
        .get();
    for (var doc in instance.docs) {
      newData.uid = uid;
      await doc.reference.update(newData.toJson());
    }
  }

  static createEvent(TaskModel task) {
    task.uid = uid;
    getTasksCollection().add(task);
  }
}
