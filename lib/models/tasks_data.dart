import 'package:flutter/material.dart';
import 'package:today_app/models/task.dart';

class TasksData extends ChangeNotifier {
  List<Task> tasks = [];

  void addTask(String newTaskTitle, DateTime dateTime) {
    final task = Task(name: newTaskTitle, dateTime: dateTime);
    tasks.add(task);
    notifyListeners();
  }

  void updateTask(Task task) {
    task.doneChange();
    notifyListeners();
  }

  void deleteTask(Task task) {
    tasks.remove(task);
    notifyListeners();
  }
}
