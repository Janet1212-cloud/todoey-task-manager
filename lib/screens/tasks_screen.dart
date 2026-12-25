import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/task_data.dart';
import '../widgets/task_title.dart';
import 'add_task_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String selectedCategory = 'All';
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lightBlueAccent,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => AddTaskScreen(),
          );
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: const BoxDecoration(
                color: Colors.lightBlueAccent,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.list,
                      size: 35,
                      color: Colors.lightBlueAccent,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Todoey',
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    'Your daily task manager',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search tasks...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value.toLowerCase();
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                      child: Wrap(
                        spacing: 8,
                        children: [
                          'All',
                          'Personal',
                          'Work',
                          'Learning',
                          'Shopping',
                        ].map((category) {
                          return ChoiceChip(
                            label: Text(category),
                            selected: selectedCategory == category,
                            onSelected: (selected) {
                              setState(() {
                                selectedCategory = category;
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                    Consumer<TaskData>(
                      builder: (context, taskData, child) {
                        return Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            '${taskData.completedTaskCount} of ${taskData.taskCount} tasks completed '
                                '— ${(taskData.taskProgress * 100).round()}%',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      },
                    ),
                    Consumer<TaskData>(
                      builder: (context, taskData, child) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                          ),
                          child: LinearProgressIndicator(
                            value: taskData.taskProgress,
                            backgroundColor: Colors.grey.shade300,
                            color: Colors.lightBlueAccent,
                            minHeight: 8,
                          ),
                        );
                      },
                    ),

                    Expanded(
                      child: Consumer<TaskData>(
                        builder: (context, taskData, child) {

                          final filteredTasks = taskData.tasks.where((task) {
                            final matchesCategory = selectedCategory == 'All' ||
                                task.category == selectedCategory;

                            final matchesSearch =
                            task.name.toLowerCase().contains(searchQuery);

                            return matchesCategory && matchesSearch;
                          }).toList();

                          return ListView.builder(
                            itemCount: filteredTasks.length,
                            itemBuilder: (context, index) {
                              final task = filteredTasks[index];

                              return TaskTile(
                                task: task,
                                onChanged: (value) {
                                  taskData.updateTask(task);
                                },
                                onDelete: () {
                                  taskData.deleteTask(task);
                                },
                                onEdit: (String currentName) {
                                  final controller = TextEditingController(
                                    text: currentName,
                                  );

                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text('Edit Task'),
                                        content: TextField(
                                          controller: controller,
                                          autofocus: true,
                                          decoration: const InputDecoration(
                                            hintText: 'Enter task name',
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: const Text('Cancel'),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              final newName = controller.text.trim();

                                              if (newName.isNotEmpty) {
                                                taskData.editTask(task, newName);
                                              }

                                              Navigator.pop(context);

                                            },
                                            child: const Text('Save'),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },

                                onProgressChanged: (newProgress) {
                                  taskData.updateTaskProgress(task, newProgress);
                                },
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}