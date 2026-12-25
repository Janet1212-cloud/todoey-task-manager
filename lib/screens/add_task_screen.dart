import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/task_data.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController taskController =
  TextEditingController();

  String selectedCategory = 'Personal';
  String selectedPriority = 'Medium';
  DateTime? selectedDueDate;

  Future<void> pickDueDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDueDate = pickedDate;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff757575),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Add Task',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                color: Colors.lightBlueAccent,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: taskController,
              autofocus: true,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                hintText: 'Enter your task',
              ),
            ),

            const SizedBox(height: 20),
            DropdownButton<String>(
              value: selectedCategory,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: 'Personal',
                  child: Text('Personal'),
                ),
                DropdownMenuItem(
                  value: 'Work',
                  child: Text('Work'),
                ),
                DropdownMenuItem(
                  value: 'Learning',
                  child: Text('Learning'),
                ),
                DropdownMenuItem(
                  value: 'Shopping',
                  child: Text('Shopping'),
                ),
              ],
              onChanged: (newCategory) {
                if (newCategory != null) {
                  setState(() {
                    selectedCategory = newCategory;
                  });
                }
              },
            ),
            const SizedBox(height: 15),

            DropdownButton<String>(
              value: selectedPriority,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: 'High',
                  child: Text('High Priority'),
                ),
                DropdownMenuItem(
                  value: 'Medium',
                  child: Text('Medium Priority'),
                ),
                DropdownMenuItem(
                  value: 'Low',
                  child: Text('Low Priority'),
                ),
              ],
              onChanged: (newPriority) {
                if (newPriority != null) {
                  setState(() {
                    selectedPriority = newPriority;
                  });
                }
              },
            ),
            const SizedBox(height: 15),

            TextButton.icon(
              onPressed: pickDueDate,
              icon: const Icon(Icons.calendar_month),
              label: Text(
                selectedDueDate == null
                    ? 'Select Due Date'
                    : 'Due Date: ${selectedDueDate!.day}/${selectedDueDate!.month}/${selectedDueDate!.year}',
              ),
            ),

            const SizedBox(height: 20),


            ElevatedButton(
              onPressed: () {
                final taskTitle = taskController.text.trim();

                if (taskTitle.isNotEmpty) {
                  Provider.of<TaskData>(
                    context,
                    listen: false,
                  ).addTask(taskTitle, selectedCategory,
                      selectedPriority, selectedDueDate,);

                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlueAccent,
                foregroundColor: Colors.white,
              ),
              child: const Text('ADD'),
            ),
          ],
        ),
      ),
    );
  }
}