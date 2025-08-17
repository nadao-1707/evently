import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier{
  User? user;
  UserModel? userModel;

  UserProvider() {
    user=FirebaseAuth.instance.currentUser;
    if(user!=null){
      initUser();
    }
  }

  initUser() async {
    userModel= await readUser();
    notifyListeners();
  }

  cleardata(){
    user=null;
    userModel=null;
    notifyListeners();
  }

  Future<UserModel?> readUser() async {
    DocumentSnapshot<UserModel> documentSnapshot = await getUsersCollection()
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .get();
    return documentSnapshot.data();
  }

  CollectionReference<UserModel> getUsersCollection() {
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
}