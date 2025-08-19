import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/base.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EventCardConnector extends BaseConnector {}

class EventCardViewModel extends BaseViewModel<EventCardConnector> {
  changeFav(String title, bool state) async {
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
