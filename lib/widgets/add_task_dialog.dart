import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class AddTaskDialog extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Add Task"),
      content: TextField(
        controller: controller,
        decoration: InputDecoration(hintText: "Enter task"),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Provider.of<TaskProvider>(context, listen: false)
                .addTask(controller.text);
            Navigator.pop(context);
          },
          child: Text("Add"),
        )
      ],
    );
  }
}