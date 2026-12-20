import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/models/task.dart';
import 'package:taskflow/services/task_insights.dart';

void main() {
  test('Plan uses calendar dates and excludes completed tasks', () {
    final now = DateTime(2026, 12, 20, 15);
    final tasks = [
      Task(title: 'Today', createdAt: now, dueDate: DateTime(2026, 12, 20, 18), category: 'İş'),
      Task(title: 'Late', createdAt: now, dueDate: DateTime(2026, 12, 19), category: 'İş'),
      Task(title: 'Done', createdAt: now, completed: true, category: 'İş'),
      Task(title: 'Later', createdAt: now),
    ];
    final result = TaskInsights(tasks, now);
    expect(result.dueOn(now).single.title, 'Today');
    expect(result.overdue.single.title, 'Late');
    expect(result.unscheduled.single.title, 'Later');
    expect(result.completion, .25);
    expect(result.categoryCompleted('İş'), 1);
    expect(result.categoryTotal('İş'), 3);
  });
  test('Empty worklist has zero completion', () {
    expect(TaskInsights([], DateTime(2026)).completion, 0);
  });
}
