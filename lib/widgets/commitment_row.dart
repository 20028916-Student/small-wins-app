import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

/// A row showing a commitment with checkbox, due date, priority pill,
/// and an expandable subtask list.
class CommitmentRow extends StatelessWidget {
  final Commitment commitment;
  final VoidCallback onToggleDone;
  final VoidCallback onToggleOpen;
  final void Function(int subtaskIndex) onToggleSubtask;

  const CommitmentRow({
    super.key,
    required this.commitment,
    required this.onToggleDone,
    required this.onToggleOpen,
    required this.onToggleSubtask,
  });

  @override
  Widget build(BuildContext context) {
    final c = commitment;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(AppTheme.radius),
        border: Border.all(
          color: c.done ? AppTheme.green.withOpacity(0.27) : AppTheme.border,
          width: 1.5,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Main row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Checkbox
                GestureDetector(
                  onTap: onToggleDone,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 22, height: 22,
                    margin: const EdgeInsets.only(top: 1),
                    decoration: BoxDecoration(
                      color: c.done ? AppTheme.green : Colors.transparent,
                      border: Border.all(
                        color: c.done ? AppTheme.green : AppTheme.border,
                        width: 2.5,
                      ),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: c.done
                        ? const Icon(Icons.check, size: 14, color: Colors.white)
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                // Name + meta
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.name,
                        style: AppTheme.bodyBold().copyWith(
                          fontSize: 15,
                          decoration: c.done ? TextDecoration.lineThrough : null,
                          color: c.done ? AppTheme.text.withOpacity(0.45) : AppTheme.text,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Wrap(
                        spacing: 7,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            c.due,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: c.due == 'Due today'
                                  ? c.priorityColor
                                  : AppTheme.muted,
                            ),
                          ),
                          Text('·', style: AppTheme.small()),
                          Text(
                            '${c.subtasksDone}/${c.subtasks.length} subtasks',
                            style: AppTheme.small().copyWith(fontSize: 11),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: c.priorityColor.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              c.priority,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: c.priorityColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Expand chevron
                GestureDetector(
                  onTap: onToggleOpen,
                  child: Container(
                    width: 28, height: 28,
                    decoration: const BoxDecoration(
                      color: AppTheme.subtle,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      c.open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      size: 18, color: AppTheme.muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Expanded subtasks
          if (c.open)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
              decoration: const BoxDecoration(
                color: AppTheme.subtle,
                border: Border(top: BorderSide(color: AppTheme.border)),
              ),
              child: Column(
                children: [
                  for (int i = 0; i < c.subtasks.length; i++)
                    GestureDetector(
                      onTap: () => onToggleSubtask(i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          border: i < c.subtasks.length - 1
                              ? const Border(bottom: BorderSide(color: AppTheme.border))
                              : null,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 18, height: 18,
                              decoration: BoxDecoration(
                                color: c.subtasks[i].done ? AppTheme.green : Colors.transparent,
                                border: Border.all(
                                  color: c.subtasks[i].done ? AppTheme.green : AppTheme.border,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: c.subtasks[i].done
                                  ? const Icon(Icons.check, size: 12, color: Colors.white)
                                  : null,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              c.subtasks[i].label,
                              style: AppTheme.body().copyWith(
                                fontSize: 13,
                                decoration: c.subtasks[i].done ? TextDecoration.lineThrough : null,
                                color: c.subtasks[i].done
                                    ? AppTheme.text.withOpacity(0.5)
                                    : AppTheme.text,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
