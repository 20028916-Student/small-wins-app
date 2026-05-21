import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import 'home_shell.dart';

/// Three-step onboarding: pick habits → set reminders → confirmation
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _step = 0;
  final Set<int> _selectedIds = {};
  final Map<String, _ReminderSlot> _reminders = {
    'morning':   _ReminderSlot(on: true,  time: '7:00 AM'),
    'afternoon': _ReminderSlot(on: true,  time: '12:30 PM'),
    'evening':   _ReminderSlot(on: false, time: '7:30 PM'),
  };

  List<Habit> get _selectedHabits =>
      _selectedIds.map((id) => habitCatalogue.firstWhere((h) => h.id == id)).toList();

  void _toggleHabit(int id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else if (_selectedIds.length < 3) {
        _selectedIds.add(id);
      }
    });
  }

  void _finish() {
    // Mark exercise as already done for the demo (matches HTML behaviour)
    final habits = _selectedHabits.map((h) => Habit(
      id: h.id, name: h.name, icon: h.icon, color: h.color,
      unit: h.unit, target: h.target,
      progress: h.id == 2 ? h.target : 0,
    )).toList();

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => HomeShell(initialHabits: habits)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: Column(
          children: [
            _StepDots(step: _step),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                child: switch (_step) {
                  0 => _Step1(
                        key: const ValueKey(0),
                        selected: _selectedIds,
                        onToggle: _toggleHabit,
                      ),
                  1 => _Step2(
                        key: const ValueKey(1),
                        reminders: _reminders,
                        onChanged: () => setState(() {}),
                      ),
                  _ => _Step3(
                        key: const ValueKey(2),
                        selected: _selectedHabits,
                      ),
                },
              ),
            ),
            _BottomBar(
              step: _step,
              canContinue: _selectedIds.length == 3 || _step != 0,
              missing: 3 - _selectedIds.length,
              onBack: _step > 0 ? () => setState(() => _step--) : null,
              onNext: () {
                if (_step < 2) {
                  setState(() => _step++);
                } else {
                  _finish();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ReminderSlot {
  bool on;
  String time;
  _ReminderSlot({required this.on, required this.time});
}

// ── Step dots ────────────────────────────────────────────────────────────────
class _StepDots extends StatelessWidget {
  final int step;
  const _StepDots({required this.step});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int i = 0; i < 3; i++) ...[
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: i == step ? 24 : 8,
              height: 4,
              decoration: BoxDecoration(
                color: i == step ? AppTheme.accent : AppTheme.accent.withOpacity(0.2),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            if (i < 2) const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }
}

// ── Step 1: habit picker ─────────────────────────────────────────────────────
class _Step1 extends StatelessWidget {
  final Set<int> selected;
  final void Function(int) onToggle;
  const _Step1({super.key, required this.selected, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final full = selected.length >= 3;
    return Column(
      children: [
        const SizedBox(height: 10),
        Text('STEP 1 OF 3', style: AppTheme.tiny()),
        const SizedBox(height: 8),
        Text('Pick your starter habits', style: AppTheme.h2()),
        const SizedBox(height: 5),
        Text('Choose exactly 3 to begin. You can change these later.',
            style: AppTheme.small()),
        const SizedBox(height: 14),
        // Slot counter
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < 3; i++) ...[
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: 38, height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < selected.length ? AppTheme.accent : Colors.transparent,
                  border: Border.all(
                    color: i < selected.length ? AppTheme.accent : AppTheme.border,
                    width: 2.5,
                  ),
                ),
                alignment: Alignment.center,
                child: i < selected.length
                    ? Text(
                        habitCatalogue.firstWhere(
                          (h) => h.id == selected.elementAt(i)
                        ).icon,
                        style: const TextStyle(fontSize: 16),
                      )
                    : Text(
                        '${i + 1}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.border,
                        ),
                      ),
              ),
              if (i < 2) const SizedBox(width: 10),
            ],
          ],
        ),
        const SizedBox(height: 14),
        // Grid
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.4,
              ),
              itemCount: habitCatalogue.length,
              itemBuilder: (_, i) {
                final h = habitCatalogue[i];
                final sel = selected.contains(h.id);
                final disabled = full && !sel;
                return Opacity(
                  opacity: disabled ? 0.38 : 1,
                  child: GestureDetector(
                    onTap: disabled ? null : () => onToggle(h.id),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 15),
                      decoration: BoxDecoration(
                        color: sel ? h.color.withOpacity(0.08) : AppTheme.card,
                        borderRadius: BorderRadius.circular(AppTheme.radius + 2),
                        border: Border.all(
                          color: sel ? h.color : AppTheme.border,
                          width: 2,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(h.icon, style: const TextStyle(fontSize: 28)),
                              const SizedBox(height: 7),
                              Text(h.name,
                                  style: AppTheme.bodyBold().copyWith(fontSize: 13)),
                              const SizedBox(height: 3),
                              Text('Daily · ${h.target} ${h.unit}',
                                  style: AppTheme.small().copyWith(fontSize: 10)),
                            ],
                          ),
                          if (sel)
                            Positioned(
                              top: 0, right: 0,
                              child: Container(
                                width: 20, height: 20,
                                decoration: BoxDecoration(
                                  color: h.color, shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.check,
                                    size: 12, color: Colors.white),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

// ── Step 2: reminders ────────────────────────────────────────────────────────
class _Step2 extends StatelessWidget {
  final Map<String, _ReminderSlot> reminders;
  final VoidCallback onChanged;
  const _Step2({super.key, required this.reminders, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final slots = [
      ('morning',   'Morning',   '🌅', ['6:00 AM', '7:00 AM', '8:30 AM']),
      ('afternoon', 'Afternoon', '☀️', ['11:00 AM', '12:30 PM', '2:00 PM']),
      ('evening',   'Evening',   '🌙', ['6:00 PM', '7:30 PM', '9:00 PM']),
    ];
    const labels = ['Early', 'Default', 'Late'];

    return Column(
      children: [
        const SizedBox(height: 10),
        Text('STEP 2 OF 3', style: AppTheme.tiny()),
        const SizedBox(height: 8),
        Text('Set reminder windows', style: AppTheme.h2()),
        const SizedBox(height: 5),
        Text("We'll nudge you at the right time each day.",
            style: AppTheme.small()),
        const SizedBox(height: 20),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            children: [
              for (final s in slots) ...[
                _ReminderCard(
                  slotKey: s.$1, label: s.$2, emoji: s.$3,
                  times: s.$4, timeLabels: labels,
                  slot: reminders[s.$1]!,
                  onChanged: onChanged,
                ),
                const SizedBox(height: 13),
              ],
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.accent.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.accent.withOpacity(0.15)),
                ),
                child: Row(
                  children: [
                    const Text('📍', style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 8),
                    Text('Detected time zone: AEST (UTC+10)',
                        style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w600,
                          color: AppTheme.accent,
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReminderCard extends StatelessWidget {
  final String slotKey, label, emoji;
  final List<String> times;
  final List<String> timeLabels;
  final _ReminderSlot slot;
  final VoidCallback onChanged;

  const _ReminderCard({
    required this.slotKey, required this.label, required this.emoji,
    required this.times, required this.timeLabels,
    required this.slot, required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(AppTheme.radius + 2),
        border: Border.all(
          color: slot.on ? AppTheme.accent.withOpacity(0.33) : AppTheme.border,
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  color: slot.on ? AppTheme.accent.withOpacity(0.10) : AppTheme.subtle,
                  borderRadius: BorderRadius.circular(13),
                ),
                alignment: Alignment.center,
                child: Text(emoji, style: const TextStyle(fontSize: 20)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: AppTheme.bodyBold().copyWith(fontSize: 15)),
                    if (slot.on)
                      Text(slot.time,
                          style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w600,
                            color: AppTheme.accent,
                          )),
                  ],
                ),
              ),
              Switch(
                value: slot.on,
                onChanged: (v) { slot.on = v; onChanged(); },
                activeColor: AppTheme.accent,
              ),
            ],
          ),
          if (slot.on) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                for (int i = 0; i < times.length; i++) ...[
                  Expanded(
                    child: GestureDetector(
                      onTap: () { slot.time = times[i]; onChanged(); },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                        decoration: BoxDecoration(
                          color: slot.time == times[i] ? AppTheme.accent : AppTheme.subtle,
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: slot.time == times[i] ? AppTheme.accent : AppTheme.border,
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(times[i],
                                style: TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.w700,
                                  color: slot.time == times[i] ? Colors.white : AppTheme.muted,
                                )),
                            const SizedBox(height: 1),
                            Text(timeLabels[i],
                                style: TextStyle(
                                  fontSize: 9,
                                  color: slot.time == times[i]
                                      ? Colors.white.withOpacity(0.7)
                                      : AppTheme.muted,
                                )),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (i < times.length - 1) const SizedBox(width: 8),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ── Step 3: confirmation ─────────────────────────────────────────────────────
class _Step3 extends StatelessWidget {
  final List<Habit> selected;
  const _Step3({super.key, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          // Tick badge
          Container(
            width: 86, height: 86,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [AppTheme.accent, AppTheme.accent.withOpacity(0.73)],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accent.withOpacity(0.31),
                  blurRadius: 40, offset: const Offset(0, 16),
                ),
              ],
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 44),
          ),
          const SizedBox(height: 16),
          Text("You're all set!", style: AppTheme.h1()),
          const SizedBox(height: 7),
          Text('Your 3 habits are ready. One small win at a time.',
              style: AppTheme.small(), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          for (final h in selected) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(AppTheme.radius),
                border: Border.all(color: h.color.withOpacity(0.16)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: h.color.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(h.icon, style: const TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(h.name, style: AppTheme.bodyBold().copyWith(fontSize: 14)),
                        Text('Daily · ${h.target} ${h.unit}',
                            style: AppTheme.small().copyWith(fontSize: 11)),
                      ],
                    ),
                  ),
                  Container(
                    width: 24, height: 24,
                    decoration: BoxDecoration(color: h.color, shape: BoxShape.circle),
                    child: const Icon(Icons.check, size: 14, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

// ── Bottom action bar ────────────────────────────────────────────────────────
class _BottomBar extends StatelessWidget {
  final int step;
  final bool canContinue;
  final int missing;
  final VoidCallback? onBack;
  final VoidCallback onNext;

  const _BottomBar({
    required this.step, required this.canContinue, required this.missing,
    required this.onBack, required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
      child: !canContinue
          ? Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.subtle,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: AppTheme.border, width: 1.5,
                  style: BorderStyle.solid,
                ),
              ),
              child: Center(
                child: Text(
                  'Select $missing more habit${missing != 1 ? 's' : ''} to continue',
                  style: AppTheme.small().copyWith(
                    fontSize: 14, fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )
          : Row(
              children: [
                if (onBack != null) ...[
                  GestureDetector(
                    onTap: onBack,
                    child: Container(
                      width: 52, height: 56,
                      decoration: BoxDecoration(
                        color: AppTheme.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppTheme.border, width: 1.5),
                      ),
                      child: const Icon(Icons.arrow_back, size: 18),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: GestureDetector(
                    onTap: onNext,
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft, end: Alignment.bottomRight,
                          colors: [AppTheme.accent, AppTheme.accent.withOpacity(0.8)],
                        ),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.accent.withOpacity(0.33),
                            blurRadius: 28, offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        step == 2 ? 'Start tracking →' : 'Continue →',
                        style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800,
                          color: Colors.white, letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
