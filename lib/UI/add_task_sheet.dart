import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddTaskSheet extends StatefulWidget {
  final Function(String title, DateTime date, String desc) add;
  final DateTime parentDate;
  const AddTaskSheet({super.key, required this.add, required this.parentDate});
  @override
  State<StatefulWidget> createState() {
    return AddTaskSheetState();
  }
}

List<String> onClick(String one, String two) {
  return [one, two];
}

class AddTaskSheetState extends State<AddTaskSheet> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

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
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Add Task', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          TextField(
            decoration: const InputDecoration(labelText: 'Task Title'),
            controller: _titleController,
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: const InputDecoration(labelText: 'Task Description'),
            controller: _descController,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 18),
              const SizedBox(width: 8),
              Text(DateFormat.yMMMEd().format(DateTime.now())),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final first = _titleController.text;
                final second = _descController.text;
                if (first != null && first.isNotEmpty) {
                  widget.add(first, widget.parentDate, second);
                }

                Navigator.pop(context, {'title': first, 'desc': second});
                onClick(first, second);
              },
              child: const Text('Add'),
            ),
          ),
        ],
      ),
    );
  }
}
