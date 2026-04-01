import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_card.dart';
import '../widgets/add_task_dialog.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<TaskProvider>(context, listen: false).loadTasks());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Task Manager")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (_) => AddTaskDialog(),
        ),
        child: Icon(Icons.add),
      ),
      body: Center(
        child: provider.isLoading
            ? CircularProgressIndicator()
            : provider.error != null
                ? Text(provider.error!)
                : StreamBuilder(
                    stream: provider.taskStream,
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return Text("No tasks yet");
                      }

                      final tasks = snapshot.data!;

                      return ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (ctx, i) => TaskCard(task: tasks[i]),
                      );
                    },
                  ),
      ),
    );
  }
}