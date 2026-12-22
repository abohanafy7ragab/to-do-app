import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_app/core/models/task_model.dart';
import 'package:to_do_app/core/task_colors.dart';
import 'package:to_do_app/fetures/home/widgets/task_dialog.dart';

class TaskBox extends StatefulWidget {
  final TaskModel task;
  const TaskBox({
    super.key,
    required this.task,
  });

  @override
  State<TaskBox> createState() => _TaskBoxState();
}

class _TaskBoxState extends State<TaskBox> {
  Color get lightColor => widget.task.color == Colors.green
      ? TaskColors.lGreen
      : widget.task.color == Colors.blue
          ? TaskColors.lBlue
          : widget.task.color == Colors.orange
              ? TaskColors.lOrange
              : widget.task.color == Colors.red
                  ? TaskColors.lRed
                  : widget.task.color == Colors.purple
                      ? TaskColors.lPurple
                      : TaskColors.lTeal;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140.h,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 25.w,
                    height: 130.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: widget.task.color),
                  ),
                  15.horizontalSpace,
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                          "${widget.task.title}",
                          style: TextStyle(
                              fontSize: 25.sp, fontWeight: FontWeight(600)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          "${widget.task.description}",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight(400),
                            color: Colors.grey,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          // softWrap: true,
                        ),
                        Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: lightColor,
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: Text(
                            "${widget.task.status}",
                            style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight(500),
                                color: widget.task.color),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            InkWell(
              onTap: () async {

                await showDialog(
                  context: context,
                  builder: (ctx) => Dialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: TaskDialog(
                        task: widget.task,
                      )),
                );
              },
              child: SizedBox(
                width: 20.w,
                height: 140.h,
                child: Center(child: Icon(Icons.arrow_forward_ios)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
