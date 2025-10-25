import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

// ignore: must_be_immutable
class TodoTile extends StatelessWidget {
  TodoTile({
    super.key,
    required this.taskname,
    required this.isCompleted,
    required this.onChaged,
    required this.deleteTask,
  });

  final String taskname;
  final bool isCompleted;
  Function(bool?)? onChaged;
  Function(BuildContext)? deleteTask;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, right: 25, top: 25),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              onPressed: deleteTask,
              icon: Icons.delete,
              backgroundColor: Colors.red,
              borderRadius: BorderRadius.circular(12),
            ),
          ],
        ),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                const Color.fromARGB(255, 70, 168, 249),
                const Color.fromARGB(255, 133, 83, 235),
              ],
            ),
          ),
          child: Row(
            children: [
              //Checkbox
              Checkbox(
                side: BorderSide(color: Colors.white),
                activeColor: Colors.white,
                hoverColor: Colors.blue[400],
                checkColor: Colors.blue,
                value: isCompleted,
                onChanged: onChaged,
              ),
              // Task name
              Text(
                taskname,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Louven',
                  decoration: isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  decorationColor: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
