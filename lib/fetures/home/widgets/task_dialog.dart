import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce/hive.dart';
import 'package:to_do_app/core/models/app_constants.dart';
import 'package:to_do_app/core/models/task_model.dart';

// ignore: must_be_immutable
class TaskDialog extends StatefulWidget {
  TaskModel task;
  TaskDialog({super.key, required this.task});

  @override
  State<TaskDialog> createState() => _TaskDialogState();
}

class _TaskDialogState extends State<TaskDialog> {
  String? myValue1;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 300.h,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          20.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 50.w,),
              Text(
                "${widget.task.title}",
                style: TextStyle(fontSize: 23.sp, fontWeight: FontWeight(600)),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.close)
              )
            ],
          ),
          30.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Change status",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight(500)),
            ),
          ),
          10.verticalSpace,
          DropdownMenu(
            // controller: statusControlller,
            width: double.infinity,
            hintText: myValue1 ?? widget.task.status,
            dropdownMenuEntries: [
              DropdownMenuEntry(label: "pending", value: "pending"),
              DropdownMenuEntry(label: "done", value: "done"),
              DropdownMenuEntry(label: "in progress", value: "in progress"),
            ],
            onSelected: (value) {
              
                myValue1 = value;
              widget.task.status = value!;
              widget.task.save();
            },
          ),
          30.verticalSpace,
          InkWell(
            onTap: () {
                Hive.box<TaskModel>(AppConstants.taskBox)
              .delete(widget.task.key);
                // tasks.remove(widget.task);
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            child: Container(
              width: 200.w,
              height: 50.h,
              decoration: BoxDecoration(
                  color: Colors.indigoAccent,
                  borderRadius: BorderRadius.circular(20.r)),
              child: Center(
                child: Text(
                  "delete task",
                  style: TextStyle(fontSize: 18.sp, color: Colors.white),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
