import 'package:get/get.dart';

import '../presentation/bindings/task_binding.dart';
import '../presentation/pages/task_list_page.dart';
import '../presentation/pages/add_task_page.dart';
import '../presentation/pages/task_detail_page.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [

    GetPage(
      name: AppRoutes.HOME,
      page: () => TaskListPage(),
      binding: TaskBinding(),
    ),

    GetPage(
      name: AppRoutes.ADD_TASK,
      page: () => AddTaskPage(),
    ),

    GetPage(
      name: AppRoutes.TASK_DETAIL,
      page: () => TaskDetailPage(),
    ),

  ];
}