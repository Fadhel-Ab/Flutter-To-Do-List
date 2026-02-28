import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/core/features/tasks/provider/task_provider.dart';

class CalendarView extends StatelessWidget {
 

  const CalendarView({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedDate = context.watch<TaskProvider>().selectedDate;

    return SizedBox(
      height: 70,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            onPressed: () {
              final provider = context.read<TaskProvider>();
              provider.changeDate(
                provider.selectedDate.subtract(const Duration(days: 1)),
              );
            },
            icon: const Icon(Icons.chevron_left),
          ),
          _DateDisplay(date: selectedDate),
          IconButton(
            onPressed: () {
              final provider=context.read<TaskProvider>();
              provider.changeDate(
                provider.selectedDate.add(const Duration(days: 1)),
              );
              
            },
            icon: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}

class _DateDisplay extends StatelessWidget {
  final DateTime date;

  const _DateDisplay({required this.date});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          DateFormat.EEEE().format(date), // Monday
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 4),
        Text(
          DateFormat.yMMMMd().format(date), // Sep 18, 2026
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}

List<DateTime> generateDays(DateTime center) {
  return List.generate(
    15,
    (int index) => center.subtract(Duration(days: 7 - index)),
  );
}
