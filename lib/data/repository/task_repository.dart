import '../datasource/task_remote_datasource.dart';
import '../models/task_model.dart';

class TaskRepository {

  final TaskRemoteDatasource datasource;

  TaskRepository(this.datasource);

  Future<List<TaskModel>> getTasks() {
    return datasource.getTasks();
  }

  Future<TaskModel> createTask(
      String title) {
    return datasource.createTask(
      title,
    );
  }

  Future<TaskModel> updateTaskStatus(
      int id,
      bool completed) {
    return datasource.updateTaskStatus(
      id,
      completed,
    );
  }

  Future<TaskModel> getTaskDetail(
      int id) {
    return datasource.getTaskDetail(
      id,
    );
  }
}