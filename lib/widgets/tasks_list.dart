import 'package:flutter/material.dart';

class TasksTile extends StatelessWidget {
  final bool isCheck;
  final String taskTitle;
  final void Function(bool?) checkboxchange;
  final void Function() listTileDelete;
  final DateTime dateTime; // موجود عندك

  const TasksTile({
    super.key,
    required this.isCheck,
    required this.taskTitle,
    required this.checkboxchange,
    required this.listTileDelete,
    required this.dateTime,
  });

  @override
  Widget build(BuildContext context) {
    String formattedDate = "${dateTime.year}/${dateTime.month.toString().padLeft(2,'0')}/${dateTime.day.toString().padLeft(2,'0')}";
    String formattedTime = "${dateTime.hour.toString().padLeft(2,'0')}:${dateTime.minute.toString().padLeft(2,'0')}";

    return Material(
      child: InkWell(
        splashColor: Colors.blueGrey.withOpacity(0.2),   
        highlightColor: Colors.blueGrey.withOpacity(0.1),
        onLongPress: listTileDelete, 
        child: ListTile(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  taskTitle,
                  style: TextStyle(
                    decoration: isCheck ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
              Text(
                "$formattedDate $formattedTime",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          trailing: Checkbox(
            activeColor: Colors.blueGrey,
            value: isCheck,
            onChanged: checkboxchange,
          ),
        ),
      ),
    );
  }
}
