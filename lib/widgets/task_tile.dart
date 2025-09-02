import 'package:flutter/material.dart';

// class TaskTile extends StatefulWidget {
//   const TaskTile({super.key});
//
//   @override
//   State<TaskTile> createState() => _TaskTileState();
// }
//
// class _TaskTileState extends State<TaskTile> {
//   bool isChecked = false;
//
//   void checkboxCallback(bool? currentCheckboxState) {
//     setState(() {
//       isChecked = currentCheckboxState ?? false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       title: Text(
//         'task 1',
//         style: TextStyle(
//           decoration: isChecked ? TextDecoration.lineThrough : null,
//         ),
//       ),
//       trailing: TaskCheckbox(
//         checkboxState: isChecked,
//         toggleCheckboxState: checkboxCallback,
//       ),
//     );
//   }
// }
//
// class TaskCheckbox extends StatelessWidget {
//   const TaskCheckbox({
//     super.key,
//     required this.checkboxState,
//     required this.toggleCheckboxState,
//   });
//
//   final bool checkboxState;
//   final void Function(bool?) toggleCheckboxState;
//
//   @override
//   Widget build(BuildContext context) {
//     return Checkbox(
//       activeColor: Colors.lightBlueAccent,
//       value: checkboxState,
//       onChanged: toggleCheckboxState,
//     );
//   }
// }

class TaskTile extends StatelessWidget {
  final String taskTitle;
  final bool isChecked;
  final void Function(bool?) checkboxCallback;
  final Function() longPressCallBack;

  const TaskTile({
    super.key,
    required this.taskTitle,
    required this.isChecked,
    required this.checkboxCallback,
    required this.longPressCallBack,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onLongPress: longPressCallBack,
      title: Text(
        taskTitle,
        style: TextStyle(
          decoration: isChecked ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Checkbox(
        activeColor: Colors.lightBlueAccent,
        value: isChecked,
        onChanged: checkboxCallback,
      ),
    );
  }
}
