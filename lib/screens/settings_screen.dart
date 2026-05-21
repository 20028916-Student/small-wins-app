import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

/// Settings screen — profile, habits list, preferences, appearance, data, support.
/// Most rows are static for now; extend as needed.
class SettingsScreen extends StatefulWidget {
  final List<Habit> habits;
  const SettingsScreen({super.key, required this.habits});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifs = true;
  bool _cloudBackup = true;
  bool _showHabits = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: AppTheme.card,
          padding: EdgeInsets.fromLTRB(
            18, MediaQuery.of(context).padding.top + 14, 18, 14,
          ),
          width: double.infinity,
          child: Text('Settings', style: AppTheme.h1()),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(14, 18, 14, 100),
            children: [
              // Profile card
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.accent.withOpacity(0.08),
                      AppTheme.accent.withOpacity(0.02),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(AppTheme.radius + 4),
                  border: Border.all(color: AppTheme.accent.withOpacity(0.15)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52, height: 52,
                      decoration: const BoxDecoration(
                        color: AppTheme.accent, shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const Text('SB',
                          style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w800,
                            color: Colors.white,
                          )),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Shuva Basnet',
                              style: AppTheme.bodyBold().copyWith(fontSize: 16)),
                          Text('shuvabasnet@example.com',
                              style: AppTheme.small().copyWith(fontSize: 12)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppTheme.border),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              // Manage habits (expandable)
              _SectionTitle('Your Habits'),
              _SectionBox(children: [
                _ExpandableRow(
                  label: 'Manage habits',
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.accentLight,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text('${widget.habits.length} active',
                        style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w700,
                          color: AppTheme.accent,
                        )),
                  ),
                  expanded: _showHabits,
                  onTap: () => setState(() => _showHabits = !_showHabits),
                ),
                if (_showHabits)
                  for (final h in widget.habits)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: const BoxDecoration(
                        border: Border(top: BorderSide(color: AppTheme.border)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 34, height: 34,
                            decoration: BoxDecoration(
                              color: h.color.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(AppTheme.radius - 6),
                            ),
                            alignment: Alignment.center,
                            child: Text(h.icon, style: const TextStyle(fontSize: 16)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(h.name, style: AppTheme.bodyBold().copyWith(fontSize: 13)),
                                Text('Daily · ${h.target} ${h.unit}',
                                    style: AppTheme.small().copyWith(fontSize: 11)),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right,
                              color: AppTheme.border, size: 18),
                        ],
                      ),
                    ),
              ]),
              const SizedBox(height: 20),
              _SectionTitle('Preferences'),
              _SectionBox(children: [
                _SettingRow(
                  label: 'Notifications',
                  trailing: Switch(
                    value: _notifs,
                    activeColor: AppTheme.accent,
                    onChanged: (v) => setState(() => _notifs = v),
                  ),
                ),
                _SettingRow(label: 'Language', valueText: 'English'),
                _SettingRow(label: 'Time zone', valueText: 'AEST', last: true),
              ]),
              const SizedBox(height: 20),
              _SectionTitle('Data'),
              _SectionBox(children: [
                _SettingRow(
                  label: 'Cloud backup',
                  trailing: Switch(
                    value: _cloudBackup,
                    activeColor: AppTheme.accent,
                    onChanged: (v) => setState(() => _cloudBackup = v),
                  ),
                ),
                _SettingRow(label: 'Export data (CSV)'),
                _SettingRow(label: 'Delete all data', danger: true, last: true),
              ]),
              const SizedBox(height: 22),
              Center(
                child: Text('Version 1.0.0',
                    style: AppTheme.small().copyWith(fontSize: 11)),
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(AppTheme.radius),
                  ),
                  alignment: Alignment.center,
                  child: const Text('Log out',
                      style: TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700,
                        color: AppTheme.danger,
                      )),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 0, 8),
      child: Text(title.toUpperCase(), style: AppTheme.tiny()),
    );
  }
}

class _SectionBox extends StatelessWidget {
  final List<Widget> children;
  const _SectionBox({required this.children});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(AppTheme.radius),
        border: Border.all(color: AppTheme.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

class _SettingRow extends StatelessWidget {
  final String label;
  final String? valueText;
  final Widget? trailing;
  final bool danger;
  final bool last;
  const _SettingRow({
    required this.label, this.valueText, this.trailing,
    this.danger = false, this.last = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        border: last ? null : const Border(
          bottom: BorderSide(color: AppTheme.border),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w500,
                color: danger ? AppTheme.danger : AppTheme.text,
              ),
            ),
          ),
          if (trailing != null) trailing!,
          if (valueText != null) ...[
            Text(valueText!, style: AppTheme.small().copyWith(fontSize: 13)),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right, color: AppTheme.border, size: 18),
          ] else if (trailing == null)
            const Icon(Icons.chevron_right, color: AppTheme.border, size: 18),
        ],
      ),
    );
  }
}

class _ExpandableRow extends StatelessWidget {
  final String label;
  final Widget trailing;
  final bool expanded;
  final VoidCallback onTap;
  const _ExpandableRow({
    required this.label, required this.trailing,
    required this.expanded, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: AppTheme.body().copyWith(fontSize: 14)),
            ),
            trailing,
            const SizedBox(width: 8),
            Icon(
              expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              color: AppTheme.muted, size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
