import '../models/task.dart';

/// Calendar-day comparisons intentionally ignore time of day.
DateTime taskDay(DateTime date) => DateTime(date.year, date.month, date.day);

class TaskInsights {
  final List<Task> tasks;
  final DateTime today;
  TaskInsights(this.tasks, DateTime now) : today = taskDay(now);

  List<Task> dueOn(DateTime day) => tasks
      .where((task) => !task.completed && task.dueDate != null &&
          taskDay(task.dueDate!) == taskDay(day))
      .toList();

  List<Task> get overdue => tasks
      .where((task) => !task.completed && task.dueDate != null &&
          taskDay(task.dueDate!).isBefore(today))
      .toList();

  List<Task> get unscheduled => tasks
      .where((task) => !task.completed && task.dueDate == null)
      .toList();

  int get completed => tasks.where((task) => task.completed).length;
  double get completion => tasks.isEmpty ? 0 : completed / tasks.length;

  int categoryTotal(String category) =>
      tasks.where((task) => task.category == category).length;

  int categoryCompleted(String category) => tasks
      .where((task) => task.category == category && task.completed)
      .length;
}
