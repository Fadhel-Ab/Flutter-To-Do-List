import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/core/features/tasks/screens/task_list_view.dart';
import 'package:to_do_list/core/features/tasks/provider/task_provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider()..loadTasks(),
      child: MaterialApp(
        title: "test1",
        theme: ThemeData(brightness: Brightness.dark),
        debugShowCheckedModeBanner: false,
        home: const MainScreen(),
      ),
    );
  }
}
