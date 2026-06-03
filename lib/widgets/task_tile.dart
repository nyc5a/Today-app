import 'package:flutter/material.dart';

class TasksTile extends StatelessWidget {
  final bool isCheck;
  final String taskTitle;
  final void Function(bool?)  checkboxchange;
    final void Function()  listTileDelete;


  TasksTile({required this.isCheck, required this.taskTitle, required this.checkboxchange,required this.listTileDelete, required DateTime dateTime});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        taskTitle,
        style: TextStyle(
          decoration: isCheck ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Checkbox(
        activeColor: Colors.blueGrey,
        value: isCheck,
        onChanged: checkboxchange,
      ),
      onLongPress: listTileDelete,
    );
  }
}


