import 'package:flutter/material.dart';

class TaskListView extends StatelessWidget {
  final DateTime date;
  final List<TaskUiModel> tasks;

  const TaskListView({super.key, required this.date, required this.tasks});

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return Center(
        child: Text(
          'no Tasks for this day',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        final task = tasks[index];
        return _TaskItem(task: task);
      },
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemCount: tasks.length,
    );
  }
}

class TaskUiModel {
  final String title;
  final bool isCompleted;

  const TaskUiModel({required this.title, this.isCompleted = false});
}

class _TaskItem extends StatelessWidget {
  final TaskUiModel task;

  const _TaskItem({required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade100,
      ),
      child: Row(
        children: [
          Icon(
            task.isCompleted
                ? Icons.check_circle
                : Icons.radio_button_unchecked,
            color: task.isCompleted ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              task.title,
              style: TextStyle(
                decoration: task.isCompleted
                    ? TextDecoration.lineThrough
                    : null,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
