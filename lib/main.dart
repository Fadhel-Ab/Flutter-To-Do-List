import 'package:flutter/material.dart';
import 'package:to_do_list/UI/calendar_view.dart';

import 'package:to_do_list/UI/add_task_sheet.dart';
import 'package:to_do_list/task_model.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "test1",
      theme: ThemeData(brightness: Brightness.dark),
      debugShowCheckedModeBanner: false,
      home: const MainApp(),
    );
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MainAppState();
  }
}

class _MainAppState extends State<MainApp> {
  DateTime selectedDate = DateTime.now();
  final List<Task> tasks = [];

  List<Task> get tasksForSelectedDate {
    return tasks.where((task) {
      return task.date.year == selectedDate.year &&
          task.date.month == selectedDate.month &&
          task.date.day == selectedDate.day;
    }).toList();
  }

  void addTask(String title, DateTime date, String description) {
    setState(() {
      tasks.add(
        Task(
          id: DateTime.now().toString(),
          title: title,
          description: description,
          date: date,
        ),
      );
    });
    print(tasks.length);
  }

  @override
  Widget build(BuildContext context) {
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
          CalendarView(
            selectedDate: selectedDate,
            onDateSelected: (date) {
              setState(() {
                selectedDate = date;
              });
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasksForSelectedDate.length,
              itemBuilder: (context, index) {
                final task = tasksForSelectedDate[index];
                return ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.description),
                  leading: Checkbox(
                    value: task.isCompleted,
                    onChanged: (value) {
                      setState(() {
                        tasksForSelectedDate[index] = task.copyWith(
                          isCompleted: value ?? false,
                        );
                      });
                      print('$value');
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
        return AddTaskSheet(add: addTask, parentDate: selectedDate);
      },
    );
  }
}
