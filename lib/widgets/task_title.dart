import 'package:flutter/material.dart';

import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final Function(bool?)? onChanged;
  final VoidCallback onDelete;
  final ValueChanged<String> onEdit;
  final Function(double) onProgressChanged;

  const TaskTile({
    super.key,
    required this.task,
    required this.onChanged,
    required this.onDelete,
    required this.onEdit,
    required this.onProgressChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 8,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: task.isDone
        ? Colors.green.shade50:
        Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              task.isDone
                  ? const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 28,
              )
                  : Checkbox(
                value: task.isDone,
                onChanged: onChanged,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.name,
                      style: TextStyle(
                        fontSize: 16,
                        decoration: task.isDone
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    Text(
                      task.category,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      'Priority: ${task.priority}',

                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: task.priority == 'High'
                            ? Colors.red
                            : task.priority == 'Medium'
                            ? Colors.orange
                            : Colors.green,
                      ),
                    ),
                    if (task.dueDate != null)
                      Text(
                        'Due: ${task.dueDate!.day}/${task.dueDate!.month}/${task.dueDate!.year}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.blue,
                        ),
                      ),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      onEdit(task.name);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: onDelete,
                  ),
                ],
              ),
            ],
          ),

          // Second Row: Progress slider and percentage
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: task.progress,
                  min: 0.0,
                  max: 1.0,
                  divisions: 100,
                  label: '${(task.progress * 100).round()}%',
                  onChanged: onProgressChanged,
                ),
              ),
              SizedBox(
                width: 45,
                child: Text(
                  '${(task.progress * 100).round()}%',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}