import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class TaskModel {
  String title;
  String description;
  DateTime date;
  TimeOfDay time;
  String category;
  String? uid;
  bool isFav= false; 

  TaskModel({
    required this.time,
    required this.description,
    required this.date,
    required this.title,
    required this.category,
    this.uid,
    this.isFav = false,
  });

  factory TaskModel.fromJson(Map<String, dynamic> data) {
    final timeString = data['time'] as String; // "14:30"
    final timeParts = timeString.split(':');
    final hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);

    return TaskModel(
      uid: data['uid'],
      category: data['category'],
      time: TimeOfDay(hour: hour, minute: minute),
      title: data['title'],
      description: data['description'],
      date: (data['date'] as Timestamp).toDate(),
      isFav: data['isFav'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "uid": uid,
      "time": "${time.hour}:${time.minute}",
      "title": title,
      "date": date,
      "description": description,
      "category": category,
      "isFav": isFav,
    };
  }
}
