import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/task_data.dart';
import 'screens/tasks_screen.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => TaskData(),
      child: const TodoeyApp(),
    ),
  );
}

class TodoeyApp extends StatelessWidget {
  const TodoeyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todoey',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TasksScreen(),

    );
  }
}