import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

/// The 10 habits the user can pick from during onboarding.
/// Matches the CATALOGUE constant in the HTML mockup exactly.
final List<Habit> habitCatalogue = [
  Habit(id: 1,  name: 'Drink water',         icon: '💧', color: AppTheme.blue,   unit: 'glasses',  target: 8),
  Habit(id: 2,  name: 'Morning exercise',    icon: '🏃', color: AppTheme.green,  unit: 'min',      target: 15),
  Habit(id: 3,  name: 'Read a book',         icon: '📖', color: AppTheme.orange, unit: 'pages',    target: 20),
  Habit(id: 4,  name: 'Meditate',            icon: '🧘', color: AppTheme.purple, unit: 'min',      target: 10),
  Habit(id: 5,  name: 'Walk 8k steps',       icon: '👟', color: AppTheme.teal,   unit: 'steps',    target: 8000),
  Habit(id: 6,  name: 'No phone before bed', icon: '📵', color: AppTheme.pink,   unit: 'min',      target: 30),
  Habit(id: 7,  name: 'Eat vegetables',      icon: '🥦', color: AppTheme.green,  unit: 'servings', target: 3),
  Habit(id: 8,  name: 'Write 3 things',      icon: '✍️', color: AppTheme.orange, unit: 'entries',  target: 3),
  Habit(id: 9,  name: 'Early to bed',        icon: '🌙', color: AppTheme.purple, unit: 'min',      target: 30),
  Habit(id: 10, name: 'Cold shower',         icon: '🚿', color: AppTheme.blue,   unit: 'sec',      target: 60),
];

/// Seed commitments for the home screen demo
List<Commitment> seedCommitments() => [
  Commitment(
    id: 1, name: 'Pay rent', due: 'Due today', priority: 'High',
    priorityColor: const Color(0xFFEF4444),
    subtasks: [
      Subtask(label: 'Transfer funds'),
      Subtask(label: 'Confirm landlord'),
    ],
  ),
  Commitment(
    id: 2, name: 'Submit assignment', due: 'Due Wed', priority: 'Med',
    priorityColor: AppTheme.orange,
    subtasks: [
      Subtask(label: 'Write intro', done: true),
      Subtask(label: 'Research'),
      Subtask(label: 'Bibliography'),
    ],
  ),
];

/// Weekly stats for the dashboard
class DayStat {
  final String day;
  final int done;
  final int total;
  final bool today;
  const DayStat(this.day, this.done, this.total, {this.today = false});
}

const List<DayStat> weekStats = [
  DayStat('Mon', 4, 5),
  DayStat('Tue', 3, 5),
  DayStat('Wed', 5, 5),
  DayStat('Thu', 2, 5),
  DayStat('Fri', 4, 5),
  DayStat('Sat', 3, 5),
  DayStat('Sun', 1, 4, today: true),
];
