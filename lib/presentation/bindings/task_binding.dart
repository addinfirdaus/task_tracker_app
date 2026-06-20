import 'package:get/get.dart';

import '../../data/datasource/task_remote_datasource.dart';
import '../../data/repository/task_repository.dart';
import '../controllers/task_controller.dart';

class TaskBinding extends Bindings {

  @override
  void dependencies() {

    Get.lazyPut(
          () => TaskRemoteDatasource(),
    );

    Get.lazyPut(
          () => TaskRepository(
        Get.find<TaskRemoteDatasource>(),
      ),
    );

    Get.lazyPut(
          () => TaskController(
        Get.find<TaskRepository>(),
      ),
    );
  }
}