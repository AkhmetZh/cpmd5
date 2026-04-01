import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({required this.task});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center, // центр
          children: [
            Image.network(
              task.isDone
                  ? "https://cdn-icons-png.flaticon.com/512/190/190411.png"
                  : "https://cdn-icons-png.flaticon.com/512/1828/1828817.png",
              width: 40,
              height: 40,
              fit: BoxFit.cover, // одинаковый размер
            ),
            SizedBox(width: 15),

            Expanded(
              child: Text(
                task.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  decoration:
                      task.isDone ? TextDecoration.lineThrough : null,
                ),
              ),
            ),

            Checkbox(
              value: task.isDone,
              onChanged: (_) => provider.toggleTask(task),
            ),
          ],
        ),
      ),
    );
  }
}