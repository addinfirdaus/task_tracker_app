import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../controllers/task_controller.dart';

class AddTaskPage extends StatelessWidget {

  final titleController =
  TextEditingController();

  final descController =
  TextEditingController();

  final formKey =
  GlobalKey<FormState>();

  final taskController =
  Get.find<TaskController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar:
      AppBar(title: Text("Add Task")),

      body: Padding(
        padding:
        EdgeInsets.all(16),

        child: Form(

          key: formKey,

          child: Column(
            children: [

              TextFormField(
                controller:
                titleController,

                validator: (value){

                  if(value == null ||
                      value.isEmpty){

                    return
                      "Title required";
                  }

                  return null;
                },
              ),

              SizedBox(height:16),

              TextFormField(
                controller:
                descController,

                validator: (value){

                  if(value == null ||
                      value.isEmpty){

                    return
                      "Description required";
                  }

                  return null;
                },
              ),

              SizedBox(height:24),

              ElevatedButton(

                onPressed: () async {

                  if(formKey
                      .currentState!
                      .validate()) {

                    await taskController
                        .addTask(
                        titleController.text);

                    Get.back();
                  }
                },

                child:
                Text("Save"),
              )
            ],
          ),
        ),
      ),
    );
  }
}