import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

/// A row showing a habit with an animated progress ring on the left.
/// - Tap row: log progress by the habit's step size
/// - Tap the +1 pill on the right: same as tap row
/// - Long-press anywhere: instantly complete the habit
class HabitRow extends StatelessWidget {
  final Habit habit;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const HabitRow({
    super.key,
    required this.habit,
    required this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final done = habit.isDone;
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: done ? habit.color.withOpacity(0.07) : AppTheme.card,
          borderRadius: BorderRadius.circular(AppTheme.radius),
          border: Border.all(
            color: done ? habit.color.withOpacity(0.3) : AppTheme.border,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            // Progress ring with emoji in center
            SizedBox(
              width: 48,
              height: 48,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: const Size(48, 48),
                    painter: _RingPainter(
                      progress: habit.progressPct,
                      color: habit.color,
                      track: AppTheme.border,
                    ),
                  ),
                  Text(
                    done ? '✓' : habit.icon,
                    style: TextStyle(
                      fontSize: done ? 18 : 20,
                      fontWeight: FontWeight.w900,
                      color: done ? habit.color : null,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 13),
            // Name + progress bar + label
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    habit.name,
                    style: AppTheme.bodyBold().copyWith(
                      fontSize: 15,
                      decoration: done ? TextDecoration.lineThrough : null,
                      color: done ? AppTheme.text.withOpacity(0.45) : AppTheme.text,
                    ),
                  ),
                  const SizedBox(height: 5),
                  // Linear progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: habit.progressPct,
                      minHeight: 4,
                      backgroundColor: AppTheme.border,
                      valueColor: AlwaysStoppedAnimation(habit.color),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    done
                        ? 'Complete! Tap to reset'
                        : '${habit.progress} / ${habit.target} ${habit.unit} · long-press to complete',
                    style: AppTheme.small().copyWith(fontSize: 11),
                  ),
                ],
              ),
            ),
            // +1 pill on the right when not done
            if (!done) ...[
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onTap,
                onLongPress: onLongPress,
                behavior: HitTestBehavior.opaque,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  decoration: BoxDecoration(
                    color: habit.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    '+${habit.stepSize}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: habit.color,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Custom painter for the circular progress ring.
class _RingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color track;
  _RingPainter({required this.progress, required this.color, required this.track});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const radius = 18.0;
    const strokeWidth = 3.5;
    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (progress > 0) {
      final progressPaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color;
}
