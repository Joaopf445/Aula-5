import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercício 6 - App de Tarefas',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const TaskScreen(),
    );
  }
}

// ─── Modelo de Tarefa ──────────────────────────────────────────────────────────
class Task {
  final String id;
  bool completed;

  Task({required this.id, this.completed = false});
}

// ─── Tela Principal ────────────────────────────────────────────────────────────
class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  bool _showCompleted = false;

  // Gera tarefas com timestamps como na imagem do exercício
  final List<Task> _tasks = List.generate(
    5,
    (i) {
      final base = DateTime(2022, 7, 9, 18, 8, 31);
      final dt = base.add(Duration(milliseconds: i * 734));
      final ts =
          '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')} '
          '${dt.hour}:${dt.minute.toString().padLeft(2, '0')}:${dt.second.toString().padLeft(2, '0')}.'
          '${dt.millisecond.toString().padLeft(3, '0')}';
      return Task(id: 'Task $ts');
    },
  );

  List<Task> get _filtered =>
      _showCompleted ? _tasks.where((t) => t.completed).toList() : _tasks.where((t) => !t.completed).toList();

  int get _uncompletedCount => _tasks.where((t) => !t.completed).length;

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('App de Tarefas'),
        content: const Text('Você está no App de Notas de Tarefas'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kindacode.com'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Botão "View Completed / View Pending" ─────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: ElevatedButton(
              onPressed: () => setState(() => _showCompleted = !_showCompleted),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[300],
                foregroundColor: Colors.white,
              ),
              child: Text(_showCompleted ? 'View Pending Tasks' : 'View Completed Tasks'),
            ),
          ),

          // ── Contador ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              'You have $_uncompletedCount uncompleted tasks',
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ),

          // ── Lista de tarefas ──────────────────────────────────
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('Nenhuma tarefa aqui.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final task = filtered[index];
                      return _TaskCard(
                        task: task,
                        onChanged: (val) => setState(() => task.completed = val ?? false),
                      );
                    },
                  ),
          ),
        ],
      ),

      // ── FAB ───────────────────────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: _showAboutDialog,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ─── Card de Tarefa ────────────────────────────────────────────────────────────
class _TaskCard extends StatelessWidget {
  final Task task;
  final ValueChanged<bool?> onChanged;

  const _TaskCard({required this.task, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.yellow[200],
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        title: Text(
          task.id,
          style: TextStyle(
            fontSize: 13,
            decoration: task.completed ? TextDecoration.lineThrough : null,
            color: task.completed ? Colors.grey : Colors.black87,
          ),
        ),
        trailing: Checkbox(
          value: task.completed,
          onChanged: onChanged,
          side: const BorderSide(color: Colors.black54),
        ),
      ),
    );
  }
}
