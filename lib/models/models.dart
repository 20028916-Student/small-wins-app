import 'package:flutter/material.dart';

/// A habit the user wants to build (e.g. "Drink water").
class Habit {
  final int id;
  final String name;
  final String icon; // emoji
  final Color color;
  final String unit;
  final int target;
  int progress;
  int streak;
  int best;
  int rate;

  Habit({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.unit,
    required this.target,
    this.progress = 0,
    this.streak = 0,
    this.best = 0,
    this.rate = 0,
  });

  bool get isDone => progress >= target;
  double get progressPct => (progress / target).clamp(0.0, 1.0);

  /// How much to increment per tap. Designed so most habits complete in 3-4 taps,
  /// giving the user a sense of progress without being tedious.
  int get stepSize {
    switch (unit) {
      case 'steps':    return 2000;  // 4 taps to complete 8000 steps
      case 'glasses':  return 2;     // 4 taps to complete 8 glasses
      case 'pages':    return 5;     // 4 taps to complete 20 pages
      case 'min':      return 5;     // 3-6 taps for typical minute targets
      case 'sec':      return 15;    // 4 taps to complete 60 sec
      case 'servings': return 1;     // 3 taps to complete
      case 'entries':  return 1;     // 3 taps to complete
      default:         return 1;
    }
  }

  /// Tap to log progress; if already done, reset to 0
  void tap() {
    if (isDone) {
      progress = 0;
    } else {
      progress = (progress + stepSize).clamp(0, target);
    }
  }

  /// Long-press to instantly complete (skip the increment dance)
  void quickComplete() {
    progress = target;
  }
}

/// A one-off commitment (assignment, appointment, bill).
class Subtask {
  final String label;
  bool done;
  Subtask({required this.label, this.done = false});
}

class Commitment {
  final int id;
  final String name;
  final String due;
  final String priority; // 'High' | 'Med' | 'Low'
  final Color priorityColor;
  final List<Subtask> subtasks;
  bool done;
  bool open;

  Commitment({
    required this.id,
    required this.name,
    required this.due,
    required this.priority,
    required this.priorityColor,
    required this.subtasks,
    this.done = false,
    this.open = false,
  });

  int get subtasksDone => subtasks.where((s) => s.done).length;
}