import 'package:evently/firebase/firebase_manager.dart';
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
    userModel= await FirebaseManager.readUser();
    notifyListeners();
  }

  cleardata(){
    user=null;
    userModel=null;
    notifyListeners();
  }
}