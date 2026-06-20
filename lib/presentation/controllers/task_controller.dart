import 'package:get/get.dart';

import '../../data/models/task_model.dart';
import '../../data/repository/task_repository.dart';

class TaskController
    extends GetxController {

  final TaskRepository repository;

  TaskController(this.repository);

  final tasks = <TaskModel>[].obs;

  final isLoading = false.obs;

  final errorMessage = "".obs;

  @override
  void onInit() {
    super.onInit();
    fetchTasks();
  }

  Future<void> fetchTasks() async {

    try {

      isLoading.value = true;

      errorMessage.value = "";

      final result =
      await repository.getTasks();

      tasks.assignAll(result);

    } catch (e) {

      errorMessage.value =
          e.toString();

    } finally {

      isLoading.value = false;

    }
  }

  Future<void> addTask(
      String title) async {

    try {

      final task =
      await repository.createTask(
        title,
      );

      tasks.insert(0, task);

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }

  Future<void> toggleStatus(
      TaskModel task) async {

    try {

      final updated =
      await repository
          .updateTaskStatus(
        task.id,
        !task.completed,
      );

      final index = tasks.indexWhere(
            (e) => e.id == task.id,
      );

      if (index != -1) {

        tasks[index] = updated;

        tasks.refresh();
      }

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }
}