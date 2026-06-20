import 'package:dio/dio.dart';

import '../../core/constant/api_constant.dart';
import '../../core/network/dio_client.dart';
import '../models/task_model.dart';

class TaskRemoteDatasource {

  final Dio dio = DioClient.dio;

  Future<List<TaskModel>> getTasks() async {

    final response =
    await dio.get(ApiConstants.tasks);

    if (response.statusCode == 200) {

      return (response.data as List)

          .map(
            (e) =>
            TaskModel.fromJson(e),
      )

          .toList();
    }

    throw Exception("Failed load tasks");
  }

  Future<TaskModel> getTaskDetail(
      int id) async {

    final response = await dio.get(
      "${ApiConstants.tasks}/$id",
    );

    return TaskModel.fromJson(
      response.data,
    );
  }

  Future<TaskModel> createTask(
      String title) async {

    final response = await dio.post(

      ApiConstants.tasks,

      data: {
        "title": title,
        "completed": false,
        "userId": 1,
      },

    );

    return TaskModel.fromJson(
      response.data,
    );
  }

  Future<TaskModel> updateTaskStatus(
      int id,
      bool completed) async {

    final response = await dio.patch(

      "${ApiConstants.tasks}/$id",

      data: {
        "completed": completed,
      },

    );

    return TaskModel.fromJson(
      response.data,
    );
  }
}