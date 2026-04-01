import 'dart:async';
import '../models/task.dart';

class TaskStreamService {
  final StreamController<List<Task>> _controller =
      StreamController<List<Task>>.broadcast();

  Stream<List<Task>> get taskStream => _controller.stream;

  void updateTasks(List<Task> tasks) {
    _controller.sink.add(tasks);
  }

  void dispose() {
    _controller.close();
  }
}