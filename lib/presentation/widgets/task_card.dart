import 'package:flutter/material.dart';

import '../../data/models/task_model.dart';

class TaskCard extends StatelessWidget {

  final TaskModel task;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      child: ListTile(

        onTap: onTap,

        title: Text(task.title),

        subtitle: Text(
          task.completed
              ? "Done"
              : "Pending",
        ),

        trailing: Checkbox(
          value: task.completed,
          onChanged: (_) {
            onToggle();
          },
        ),
      ),
    );
  }
}