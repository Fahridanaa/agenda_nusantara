import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../utils/constants.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;

  const TaskCard({super.key, required this.task, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final isDone = task.isDone == 1;
    final isImportant = task.category == 'penting';

    return Card(
      color: AppColors.cardWhite,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Checkbox(
          value: isDone,
          activeColor: AppColors.normalGreen,
          onChanged: (_) => onToggle(),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
            decoration: isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          task.dueDate,
          style: AppStyles.subtitleText,
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isImportant
                ? AppColors.importantRed.withOpacity(0.1)
                : AppColors.normalGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.arrow_forward_ios,
                size: 12,
                color: isImportant
                    ? AppColors.importantRed
                    : AppColors.normalGreen,
              ),
              const SizedBox(width: 4),
              Text(
                isImportant ? 'Penting' : 'Biasa',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isImportant
                      ? AppColors.importantRed
                      : AppColors.normalGreen,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
