import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_stream_service.dart';
import 'dart:math';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];
  final TaskStreamService _streamService = TaskStreamService();

  bool isLoading = false;
  String? error;

  List<Task> get tasks => _tasks;
  Stream<List<Task>> get taskStream => _streamService.taskStream;

  void loadTasks() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 2));

    try {
      _tasks.addAll([
        Task(id: "1", title: "Study Flutter"),
        Task(id: "2", title: "Complete Assignment"),
      ]);

      _streamService.updateTasks(_tasks);
      error = null;
    } catch (e) {
      error = "Failed to load tasks";
    }

    isLoading = false;
    notifyListeners();
  }

  void addTask(String title) {
    final newTask = Task(
      id: Random().nextDouble().toString(),
      title: title,
    );

    _tasks.add(newTask);
    _streamService.updateTasks(_tasks);
    notifyListeners();
  }

  void toggleTask(Task task) {
    task.isDone = !task.isDone;
    _streamService.updateTasks(_tasks);
    notifyListeners();
  }
}