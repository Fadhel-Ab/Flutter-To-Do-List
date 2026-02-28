import 'package:flutter/material.dart';
import 'package:to_do_list/core/features/tasks/models/task_model.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/core/features/tasks/provider/task_provider.dart';
import 'calendar_view.dart';
import 'add_task_sheet.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MainAppState();
  }
}

class _MainAppState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    final selectedDate = context.watch<TaskProvider>().selectedDate;
    final tasksForSelectedDate = context
        .watch<TaskProvider>()
        .tasksForSelectedDate;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _openAddTaskSheet();
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CalendarView(),
          Expanded(
            child: ListView.builder(
              itemCount: tasksForSelectedDate.length,
              itemBuilder: (context, index) {
                final task = tasksForSelectedDate[index];
                return Dismissible(
                  key: ValueKey(task.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    color: Colors.red,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    context.read<TaskProvider>().deleteTask(task.id);
                  },
                  child: ListTile(
                    title: Text(task.title),
                    subtitle: Text(task.description),
                    leading: Checkbox(
                      value: task.isCompleted,
                      onChanged: (value) {
                        context.read<TaskProvider>().toggleTask(task.id);
                        print('$value');
                      },
                    ),
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => EditTaskSheet(task: task),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openAddTaskSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return AddTaskSheet();
      },
    );
  }
}

class EditTaskSheet extends StatefulWidget {
  final Task task;
  const EditTaskSheet({super.key, required this.task});

  @override
  State<StatefulWidget> createState() {
    return _EditTaskSheetState();
  }
}

class _EditTaskSheetState extends State<EditTaskSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descController = TextEditingController(text: widget.task.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 16,
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Edit Task', style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(labelText: 'Task Title'),
            controller: _titleController,
          ),
          SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(labelText: 'Task Description'),
            controller: _descController,
          ),
          SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.read<TaskProvider>().updateTask(
                  taskId: widget.task.id,
                  title: _titleController.text,
                  desc: _descController.text,
                );
                Navigator.pop(context);
              },
              child: Text('Edit'),
            ),
          ),
        ],
      ),
    );
  }
}
