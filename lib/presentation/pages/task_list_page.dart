import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/widgets/eror_widget.dart';
import '../../routes/app_routes.dart';
import '../controllers/task_controller.dart';
import '../widgets/task_card.dart';

import '../../core/widgets/loading_widget.dart';
import '../../core/widgets/empty_widget.dart';

class TaskListPage extends GetView<TaskController> {

  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Task Tracker"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(
            AppRoutes.ADD_TASK,
          );
        },
        child: const Icon(Icons.add),
      ),

      body: Obx(() {

        /// Loading
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        /// Error
        if (controller.errorMessage.value.isNotEmpty) {

          return AppErrorWidget(

            message:
            controller.errorMessage.value,

            onRetry: () {
              controller.fetchTasks();
            },

          );
        }

        /// Empty
        if (controller.tasks.isEmpty) {

          return const EmptyWidget(
            message: "No Task Available",
          );
        }

        return RefreshIndicator(

          onRefresh: () async {
            await controller.fetchTasks();
          },

          child: ListView.builder(

            padding: const EdgeInsets.all(12),

            itemCount:
            controller.tasks.length,

            itemBuilder: (context, index) {

              final task =
              controller.tasks[index];

              return TaskCard(

                task: task,

                onTap: () {

                  Get.toNamed(
                    AppRoutes.TASK_DETAIL,
                    arguments: task,
                  );
                },

                onToggle: () {

                  controller.toggleStatus(
                    task,
                  );
                },
              );
            },
          ),
        );
      }),
    );
  }
}