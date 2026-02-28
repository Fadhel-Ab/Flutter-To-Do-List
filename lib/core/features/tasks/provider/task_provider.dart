import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_list/core/features/tasks/models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  DateTime selectedDate = DateTime.now();
  List<Task> _tasks = [];

  List<Task> get tasksForSelectedDate {
    return _tasks.where((task) {
      return DateUtils.isSameDay(task.date, selectedDate);
    }).toList();
  }

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final data =prefs.getStringList('tasks') ?? [];

    _tasks
    ..clear()
    ..addAll(
      data.map((t)=>Task.fromJson(jsonDecode(t))),
    );
    notifyListeners();
  }

  Future<void> _saveTasks() async {
    final prefs =await SharedPreferences.getInstance();
    final data= _tasks.map((t)=> jsonEncode(t.toJson())).toList();
    await prefs.setStringList('tasks', data);
  }



  void changeDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void addTask({required String title, String? desc, required DateTime date}) {
    final newTask = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: desc?.trim() ?? '',
      date: date,
    );
    //_tasks.add(task); works as well if immutability is not required cant work with things set to final
    _tasks = [..._tasks, newTask];
    notifyListeners();
    _saveTasks();
  }

  // this is for check-box task is set to done or not
  void toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);

    if (index == -1) return;

    _tasks[index] = _tasks[index].copyWith(
      isCompleted: !_tasks[index].isCompleted,
    );
    notifyListeners();
    _saveTasks();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
    _saveTasks();
  }

  void updateTask({
    required taskId,
    String? title,
    String? desc,
    DateTime? date,
  }) {
    final index = _tasks.indexWhere((i) => i.id == taskId);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(
      title: title?.trim(),
      description: desc?.trim(),
      date: date,
    );
    notifyListeners();
    _saveTasks();
  }
}
