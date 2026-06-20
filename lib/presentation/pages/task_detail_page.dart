import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/task_model.dart';

class TaskDetailPage
    extends StatelessWidget {

  const TaskDetailPage({super.key});

  @override
  Widget build(BuildContext context) {

    final TaskModel task =
        Get.arguments;

    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Task Detail"),
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
              task.title,
              style:
              const TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              "Task ID : ${task.id}",
            ),

            Text(
              "User ID : ${task.userId}",
            ),

            Text(
              "Status : ${task.completed ? 'Done' : 'Pending'}",
            ),
          ],
        ),
      ),
    );
  }
}