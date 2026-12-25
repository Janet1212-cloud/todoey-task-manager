import 'package:flutter/foundation.dart';
import '../models/task.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class TaskData extends ChangeNotifier {
  TaskData() {
    loadTasks();
  }

  List<Task> tasks = [];
  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();

    final taskList = tasks.map((task) {
      return {
        'name': task.name,
        'isDone': task.isDone,
        'progress': task.progress,
        'category': task.category,
        'priority': task.priority,
        'dueDate': task.dueDate?.toIso8601String(),
      };
    }).toList();

    final encodedTasks = jsonEncode(taskList);

    await prefs.setString('tasks', encodedTasks);
  }

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();

    final savedTasks = prefs.getString('tasks');

    if (savedTasks != null) {
      final decodedTasks = jsonDecode(savedTasks) as List;

      tasks = decodedTasks.map((task) {
        return Task(
          name: task['name'] ?? 'Untitled Task',
          isDone: task['isDone'] ?? false,
          progress: (task['progress'] ?? 0.0).toDouble(),
          category: task['category'] ?? 'Personal',
          priority: task['priority'] ?? 'Medium',
          dueDate: task['dueDate'] != null
              ? DateTime.parse(task['dueDate'])
              : null,
        );
      }).toList();
    }

    notifyListeners();
  }

  int get taskCount {
    return tasks.length;
  }
  int get completedTaskCount {
    return tasks.where((task) => task.isDone).length;
  }
  double get taskProgress {
    if (tasks.isEmpty) {
      return 0.0;
    }
    double totalProgress = 0.0;
    for (var task in tasks) {
      totalProgress += task.progress;
    }
    return totalProgress / tasks.length;
  }

  void addTask(String newTaskTitle, String category,
      String priority,DateTime? dueDate) {
    tasks.add(
      Task(
        name: newTaskTitle,
        category: category,
        priority: priority,
        dueDate: dueDate,
      ),
    );

    saveTasks();
    notifyListeners();
  }


  void editTask(Task task, String newName) {
    task.name = newName;
    saveTasks();
    notifyListeners();
  }

  void updateTask(Task task) {
    task.isDone = !task.isDone;
    if(task.isDone) {
      task.progress = 1.0;
    } else {
      task.progress = 0.0;
    }
    saveTasks();
    notifyListeners();
  }
  void updateTaskProgress(Task task, double newProgress) {
    task.progress = newProgress;
    task.isDone = newProgress == 1.0;

    saveTasks();
    notifyListeners();
  }

  void deleteTask(Task task) {
    tasks.remove(task);
    saveTasks();
    notifyListeners();
  }
}