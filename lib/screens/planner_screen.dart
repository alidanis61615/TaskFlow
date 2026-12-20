import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_insights.dart';

class PlannerScreen extends StatelessWidget {
  const PlannerScreen({super.key, required this.tasks});
  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    final insights = TaskInsights(tasks, DateTime.now());
    final colors = Theme.of(context).colorScheme;
    Widget group(String title, List<Task> items, IconData icon) => Card(
      child: ExpansionTile(
        initiallyExpanded: items.isNotEmpty,
        leading: Icon(icon),
        title: Text(title),
        trailing: Text('${items.length}', style: TextStyle(color: colors.primary)),
        children: items.isEmpty
            ? [const ListTile(title: Text('Planlanmış görev yok.'))]
            : items.map((task) => ListTile(
                title: Text(task.title),
                subtitle: Text(task.category),
                leading: Icon(task.priority == 2
                    ? Icons.priority_high : Icons.radio_button_unchecked),
              )).toList(),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Haftalık plan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('İlerleme özeti', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 10),
                  Text('%${(insights.completion * 100).round()} tamamlandı',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: insights.completion),
                  const SizedBox(height: 8),
                  Text('${insights.completed} / ${tasks.length} görev'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          group('Gecikenler', insights.overdue, Icons.schedule),
          ...List.generate(7, (index) {
            final date = DateTime(insights.today.year, insights.today.month,
                insights.today.day + index);
            final label = index == 0 ? 'Bugün' : index == 1 ? 'Yarın'
                : '${date.day}.${date.month}.${date.year}';
            return group(label, insights.dueOn(date), Icons.calendar_today_outlined);
          }),
          group('Tarih belirlenmemiş', insights.unscheduled, Icons.inbox_outlined),
          const SizedBox(height: 20),
          Text('Kategori analizi', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...Task.categories.map((name) {
            final total = insights.categoryTotal(name);
            final done = insights.categoryCompleted(name);
            return Card(child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('$name · $done/$total'),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: total == 0 ? 0 : done / total),
              ]),
            ));
          }),
        ],
      ),
    );
  }
}
