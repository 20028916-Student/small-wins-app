import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/habit_row.dart';
import '../widgets/commitment_row.dart';
import 'dashboard_screen.dart';
import 'settings_screen.dart';

/// Bottom-tab navigation container.
class HomeShell extends StatefulWidget {
  final List<Habit> initialHabits;
  const HomeShell({super.key, required this.initialHabits});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tab = 0;
  late List<Habit> _habits;
  late List<Commitment> _commits;
  int _nextHabitId = 100;
  int _nextCommitId = 100;

  @override
  void initState() {
    super.initState();
    _habits = widget.initialHabits;
    _commits = seedCommitments();
  }

  void _tapHabit(int id) {
    setState(() {
      final h = _habits.firstWhere((x) => x.id == id);
      h.tap();
    });
  }

  void _quickCompleteHabit(int id) {
    setState(() {
      final h = _habits.firstWhere((x) => x.id == id);
      h.quickComplete();
    });
  }

  void _toggleCommitDone(int id) {
    setState(() {
      final c = _commits.firstWhere((x) => x.id == id);
      c.done = !c.done;
    });
  }

  void _toggleCommitOpen(int id) {
    setState(() {
      final c = _commits.firstWhere((x) => x.id == id);
      c.open = !c.open;
    });
  }

  void _toggleSubtask(int commitId, int idx) {
    setState(() {
      final c = _commits.firstWhere((x) => x.id == commitId);
      c.subtasks[idx].done = !c.subtasks[idx].done;
    });
  }

  /// Called when the Quick Add sheet successfully creates something.
  void _onQuickAdd(String type, String name, String frequency) {
    setState(() {
      if (type == 'habit') {
        // Pick a color from the palette
        final colors = [
          AppTheme.blue, AppTheme.green, AppTheme.orange,
          AppTheme.purple, AppTheme.teal, AppTheme.pink,
        ];
        _habits.add(Habit(
          id: _nextHabitId++,
          name: name,
          icon: '⭐',
          color: colors[_habits.length % colors.length],
          unit: 'times',
          target: 1,
        ));
      } else {
        _commits.add(Commitment(
          id: _nextCommitId++,
          name: name,
          due: frequency == 'Daily' ? 'Due today' : 'Due soon',
          priority: 'Med',
          priorityColor: AppTheme.orange,
          subtasks: [],
        ));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: IndexedStack(
        index: _tab,
        children: [
          HomeTab(
            habits: _habits,
            commits: _commits,
            onTapHabit: _tapHabit,
            onLongPressHabit: _quickCompleteHabit,
            onToggleDone: _toggleCommitDone,
            onToggleOpen: _toggleCommitOpen,
            onToggleSubtask: _toggleSubtask,
            onQuickAdd: _onQuickAdd,
          ),
          DashboardScreen(habits: _habits),
          SettingsScreen(habits: _habits),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppTheme.card,
        selectedItemColor: AppTheme.accent,
        unselectedItemColor: AppTheme.muted,
        selectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Settings'),
        ],
      ),
    );
  }
}

// ── Home tab ─────────────────────────────────────────────────────────────────
class HomeTab extends StatelessWidget {
  final List<Habit> habits;
  final List<Commitment> commits;
  final void Function(int) onTapHabit;
  final void Function(int) onLongPressHabit;
  final void Function(int) onToggleDone;
  final void Function(int) onToggleOpen;
  final void Function(int commitId, int idx) onToggleSubtask;
  final void Function(String type, String name, String frequency) onQuickAdd;

  const HomeTab({
    super.key,
    required this.habits, required this.commits,
    required this.onTapHabit, required this.onLongPressHabit,
    required this.onToggleDone,
    required this.onToggleOpen, required this.onToggleSubtask,
    required this.onQuickAdd,
  });

  @override
  Widget build(BuildContext context) {
    final hDone = habits.where((h) => h.isDone).length;
    final cDone = commits.where((c) => c.done).length;

    return Stack(
      children: [
        ListView(
          padding: EdgeInsets.zero,
          children: [
            // Hero header
            Container(
              padding: EdgeInsets.fromLTRB(
                18, MediaQuery.of(context).padding.top + 14, 18, 24,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [AppTheme.accent, AppTheme.accent.withOpacity(0.8)],
                ),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('SUN, 19 APR 2026',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white.withOpacity(0.6),
                                  letterSpacing: 0.3,
                                )),
                            const SizedBox(height: 2),
                            const Text('Good morning, Shuva 👋',
                                style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w800,
                                  color: Colors.white, letterSpacing: -0.3,
                                )),
                          ],
                        ),
                      ),
                      Container(
                        width: 42, height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3), width: 2,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: const Text('SB',
                            style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w800,
                              color: Colors.white,
                            )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 13),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: Colors.white.withOpacity(0.22)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('🔥', style: TextStyle(fontSize: 14)),
                        SizedBox(width: 6),
                        Text('11-day streak!',
                            style: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w800,
                              color: Colors.white,
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _HeroStat(value: '$hDone/${habits.length}', label: 'Habits'),
                      const SizedBox(width: 8),
                      _HeroStat(value: '$cDone/${commits.length}', label: 'Commits'),
                      const SizedBox(width: 8),
                      const _HeroStat(value: '2', label: 'Due today'),
                    ],
                  ),
                ],
              ),
            ),
            // Sections
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 18, 14, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Today's Habits", style: AppTheme.h3()),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppTheme.accentLight,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text('$hDone/${habits.length} done',
                            style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w700,
                              color: AppTheme.accent,
                            )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  for (final h in habits)
                    HabitRow(
                      habit: h,
                      onTap: () => onTapHabit(h.id),
                      onLongPress: () => onLongPressHabit(h.id),
                    ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Commitments', style: AppTheme.h3()),
                      Text('Tap ↕ to expand', style: AppTheme.small()),
                    ],
                  ),
                  const SizedBox(height: 12),
                  for (final c in commits)
                    CommitmentRow(
                      commitment: c,
                      onToggleDone: () => onToggleDone(c.id),
                      onToggleOpen: () => onToggleOpen(c.id),
                      onToggleSubtask: (i) => onToggleSubtask(c.id, i),
                    ),
                ],
              ),
            ),
          ],
        ),
        // FAB
        Positioned(
          bottom: 16, right: 14,
          child: GestureDetector(
            onTap: () => _showQuickAdd(context),
            child: Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [AppTheme.accent, AppTheme.accent.withOpacity(0.73)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accent.withOpacity(0.37),
                    blurRadius: 20, offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 24),
            ),
          ),
        ),
      ],
    );
  }

  void _showQuickAdd(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => QuickAddSheet(onAdd: onQuickAdd),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String value;
  final String label;
  const _HeroStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.14),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.18)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value,
                style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w800,
                  color: Colors.white,
                )),
            Text(label,
                style: TextStyle(
                  fontSize: 10, color: Colors.white.withOpacity(0.6),
                )),
          ],
        ),
      ),
    );
  }
}

// ── Quick Add bottom sheet ───────────────────────────────────────────────────
class QuickAddSheet extends StatefulWidget {
  final void Function(String type, String name, String frequency) onAdd;
  const QuickAddSheet({super.key, required this.onAdd});

  @override
  State<QuickAddSheet> createState() => _QuickAddSheetState();
}

class _QuickAddSheetState extends State<QuickAddSheet> {
  String _type = 'habit';
  String _freq = 'Daily';
  final _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_nameCtrl.text.trim().isEmpty) return;
    widget.onAdd(_type, _nameCtrl.text.trim(), _freq);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_type[0].toUpperCase()}${_type.substring(1)} added!'),
        duration: const Duration(seconds: 2),
        backgroundColor: AppTheme.accent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ready = _nameCtrl.text.trim().isNotEmpty;
    return Container(
      padding: EdgeInsets.fromLTRB(
        18, 18, 18, MediaQuery.of(context).viewInsets.bottom + 34,
      ),
      decoration: const BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36, height: 4,
              decoration: BoxDecoration(
                color: AppTheme.border,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Quick Add', style: AppTheme.h2().copyWith(fontSize: 18)),
          const SizedBox(height: 16),
          // Type segmented control
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: AppTheme.subtle,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Row(
              children: [
                for (final t in ['habit', 'commitment'])
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _type = t),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: _type == t ? AppTheme.card : Colors.transparent,
                          borderRadius: BorderRadius.circular(9),
                          boxShadow: _type == t
                              ? [BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 4, offset: const Offset(0, 1),
                                )]
                              : null,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          t[0].toUpperCase() + t.substring(1),
                          style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w700,
                            color: _type == t ? AppTheme.text : AppTheme.muted,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('NAME', style: AppTheme.tiny().copyWith(fontSize: 11)),
          const SizedBox(height: 6),
          TextField(
            controller: _nameCtrl,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) { if (ready) _submit(); },
            decoration: InputDecoration(
              hintText: _type == 'habit'
                  ? 'e.g. "Drink water daily"'
                  : 'e.g. "Pay rent every 1st"',
              filled: true,
              fillColor: AppTheme.bg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppTheme.border, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppTheme.border, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppTheme.accent, width: 1.5),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            ),
          ),
          const SizedBox(height: 14),
          Text('FREQUENCY', style: AppTheme.tiny().copyWith(fontSize: 11)),
          const SizedBox(height: 8),
          Row(
            children: [
              for (int i = 0; i < 3; i++) ...[
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _freq = ['Daily', 'Weekly', 'Monthly'][i]),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      decoration: BoxDecoration(
                        color: _freq == ['Daily', 'Weekly', 'Monthly'][i]
                            ? AppTheme.accent : AppTheme.subtle,
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(
                          color: _freq == ['Daily', 'Weekly', 'Monthly'][i]
                              ? AppTheme.accent : AppTheme.border,
                          width: 1.5,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        ['Daily', 'Weekly', 'Monthly'][i],
                        style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w700,
                          color: _freq == ['Daily', 'Weekly', 'Monthly'][i]
                              ? Colors.white : AppTheme.muted,
                        ),
                      ),
                    ),
                  ),
                ),
                if (i < 2) const SizedBox(width: 8),
              ],
            ],
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: ready ? _submit : null,
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                gradient: ready
                    ? LinearGradient(
                        begin: Alignment.topLeft, end: Alignment.bottomRight,
                        colors: [AppTheme.accent, AppTheme.accent.withOpacity(0.73)],
                      )
                    : null,
                color: ready ? null : AppTheme.accent.withOpacity(0.13),
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Text(
                ready ? 'Add $_type' : 'Enter a name first',
                style: TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w800,
                  color: ready ? Colors.white : AppTheme.muted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}