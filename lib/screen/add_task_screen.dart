import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/tasks_data.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  String? newTexttitle;

  Future<void> _pickDateTimeAndSave(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate == null) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime == null) return;

    final selectedDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    Provider.of<TasksData>(context, listen: false)
        .addTask(newTexttitle ?? '', selectedDateTime);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Add Tasks',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 25,
              color: Colors.blueGrey[900],
              fontWeight: FontWeight.bold,
            ),
          ),
          TextField(
            autofocus: true,
            textAlign: TextAlign.center,
            onChanged: (newText) {
              newTexttitle = newText;
            },
          ),
          const SizedBox(height: 15),
          TextButton(
            onPressed: () {
              if (newTexttitle == null || newTexttitle!.trim().isEmpty) return;
              _pickDateTimeAndSave(context);
            },
            style: TextButton.styleFrom(
              backgroundColor: Colors.blueGrey,
              foregroundColor: Colors.white,
            ),
            child: const Text('التالي ➜ اختيار التاريخ والوقت'),
          ),
        ],
      ),
    );
  }
}
