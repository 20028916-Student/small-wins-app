import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

/// Weekly progress dashboard with bar chart, stats grid, and habit streaks.
class DashboardScreen extends StatefulWidget {
  final List<Habit> habits;
  const DashboardScreen({super.key, required this.habits});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selDay = 6;

  @override
  Widget build(BuildContext context) {
    final totalDone = weekStats.fold(0, (sum, d) => sum + d.done);
    final totalPoss = weekStats.fold(0, (sum, d) => sum + d.total);
    final rate = (totalDone / totalPoss * 100).round();

    // Wrap whole screen in a SafeArea + single scrollable ListView so it scrolls
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header
          Container(
            color: AppTheme.card,
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Dashboard', style: AppTheme.h1()),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.subtle,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    children: [
                      Text('‹', style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800,
                        color: AppTheme.accent,
                      )),
                      const SizedBox(width: 8),
                      Text('This week', style: AppTheme.small().copyWith(
                        fontSize: 12, fontWeight: FontWeight.w600,
                      )),
                      const SizedBox(width: 8),
                      Text('›', style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800,
                        color: AppTheme.accent,
                      )),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Body content
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 18, 14, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Big stat card with bar chart
                Container(
                  padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                      colors: [AppTheme.accent, AppTheme.accent.withOpacity(0.73)],
                    ),
                    borderRadius: BorderRadius.circular(AppTheme.radius + 6),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.accent.withOpacity(0.27),
                        blurRadius: 32, offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('WEEKLY RATE',
                                  style: TextStyle(
                                    fontSize: 10, fontWeight: FontWeight.w700,
                                    color: Colors.white.withOpacity(0.6),
                                    letterSpacing: 0.8,
                                  )),
                              const SizedBox(height: 3),
                              Text('$rate%',
                                  style: const TextStyle(
                                    fontSize: 50, fontWeight: FontWeight.w800,
                                    color: Colors.white, height: 1, letterSpacing: -2,
                                  )),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('DONE',
                                  style: TextStyle(
                                    fontSize: 10, fontWeight: FontWeight.w700,
                                    color: Colors.white.withOpacity(0.6),
                                    letterSpacing: 0.8,
                                  )),
                              const SizedBox(height: 3),
                              RichText(
                                text: TextSpan(
                                  style: const TextStyle(
                                    fontSize: 28, fontWeight: FontWeight.w800,
                                    color: Colors.white, letterSpacing: -1,
                                  ),
                                  children: [
                                    TextSpan(text: '$totalDone'),
                                    TextSpan(
                                      text: '/$totalPoss',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.white.withOpacity(0.55),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        height: 80,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            for (int i = 0; i < weekStats.length; i++) ...[
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() => _selDay = i),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Expanded(
                                        child: Align(
                                          alignment: Alignment.bottomCenter,
                                          child: AnimatedContainer(
                                            duration: const Duration(milliseconds: 250),
                                            height: (weekStats[i].done / weekStats[i].total) * 62,
                                            decoration: BoxDecoration(
                                              color: _selDay == i
                                                  ? Colors.white
                                                  : Colors.white.withOpacity(0.32),
                                              borderRadius: const BorderRadius.vertical(
                                                top: Radius.circular(4),
                                                bottom: Radius.circular(3),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(weekStats[i].day,
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: _selDay == i
                                                ? FontWeight.w800 : FontWeight.w500,
                                            color: _selDay == i
                                                ? Colors.white
                                                : Colors.white.withOpacity(0.5),
                                          )),
                                    ],
                                  ),
                                ),
                              ),
                              if (i < weekStats.length - 1) const SizedBox(width: 5),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                // 2x2 stat grid
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.5,
                  children: [
                    _StatTile(icon: '🏆', label: 'Best streak', value: '12 days', color: AppTheme.orange),
                    _StatTile(icon: '⚡', label: 'Active habits', value: '${widget.habits.length}', color: AppTheme.accent),
                    _StatTile(icon: '🎯', label: 'Completion rate', value: '$rate%', color: AppTheme.green),
                    _StatTile(icon: '📅', label: 'Commits done', value: '0 / 2', color: AppTheme.purple),
                  ],
                ),
                const SizedBox(height: 22),
                Text('Habit Streaks', style: AppTheme.h3()),
                const SizedBox(height: 12),
                for (final h in widget.habits)
                  Container(
                    margin: const EdgeInsets.only(bottom: 9),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                    decoration: BoxDecoration(
                      color: AppTheme.card,
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 38, height: 38,
                          decoration: BoxDecoration(
                            color: h.color.withOpacity(0.10),
                            borderRadius: BorderRadius.circular(AppTheme.radius - 4),
                          ),
                          alignment: Alignment.center,
                          child: Text(h.icon, style: const TextStyle(fontSize: 18)),
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(h.name, style: AppTheme.bodyBold().copyWith(fontSize: 14)),
                              const SizedBox(height: 6),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: h.progressPct,
                                  minHeight: 5,
                                  backgroundColor: AppTheme.border,
                                  valueColor: AlwaysStoppedAnimation(h.color),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('🔥${h.streak}d',
                                style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w800,
                                  color: h.color,
                                )),
                            Text('${(h.progressPct * 100).round()}%',
                                style: AppTheme.small().copyWith(fontSize: 10)),
                          ],
                        ),
                      ],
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

class _StatTile extends StatelessWidget {
  final String icon, label, value;
  final Color color;
  const _StatTile({required this.icon, required this.label,
                   required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(AppTheme.radius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(icon, style: const TextStyle(fontSize: 22)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.w800,
                    color: color, letterSpacing: -0.5,
                  )),
              Text(label, style: AppTheme.small().copyWith(fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }
}