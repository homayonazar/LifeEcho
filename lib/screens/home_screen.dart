import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/life_echo_models.dart';
import '../widgets/life_echo_header.dart';

/// Tab 1: Home screen matching the LifeEcho overview layout.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.weeklyLogs,
    required this.selectedDayIndex,
    required this.goalRoutine,
    required this.onSelectDay,
    required this.onNavigateToTab,
  });

  final List<DailyLog> weeklyLogs;
  final int selectedDayIndex;
  final WeeklyRoutine goalRoutine;
  final ValueChanged<int> onSelectDay;
  final ValueChanged<int> onNavigateToTab;

  @override
  Widget build(BuildContext context) {
    final DailyLog today = weeklyLogs[selectedDayIndex];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        children: [
          LifeEchoHeader(
            echoScore: today.echoScore,
            goalRoutineName: goalRoutine.name,
          ),
          const SizedBox(height: 16),
          const Text(
            'Good morning',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              color: LifeEchoColors.textDark,
            ),
          ),
          const SizedBox(height: 4),
          const _SubtitleWithAccent(
            text: 'Small habits, lasting change.',
            underlineWidth: 88,
          ),
          const SizedBox(height: 18),
          const Text(
            'Today at a glance',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: LifeEchoColors.textDark,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _GlanceCard(
                  icon: CupertinoIcons.drop,
                  iconBg: LifeEchoColors.softMint,
                  iconColor: LifeEchoColors.accentGreen,
                  title: 'Water',
                  value:
                      '${_formatNum(today.waterLiters)} / ${_formatNum(goalRoutine.waterLiters)} L',
                  onTap: () => onNavigateToTab(1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GlanceCard(
                  icon: CupertinoIcons.moon_stars,
                  iconBg: LifeEchoColors.badgeOrangeBg,
                  iconColor: LifeEchoColors.badgeOrangeText,
                  title: 'Sleep',
                  value: '${_formatNum(today.sleepHours)} h',
                  onTap: () => onNavigateToTab(1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _GlanceCard(
                  icon: Icons.directions_run,
                  iconBg: LifeEchoColors.softMint,
                  iconColor: LifeEchoColors.primaryGreen,
                  title: 'Activity',
                  value: today.activityLabel,
                  onTap: () => onNavigateToTab(1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GlanceCard(
                  icon: CupertinoIcons.wind,
                  iconBg: LifeEchoColors.softMint,
                  iconColor: LifeEchoColors.accentGreen,
                  title: 'Air quality',
                  value: today.airQualityLabel,
                  badgeText: 'AQI ${today.aqi}',
                  isPoorBadge: today.aqi > 100,
                  onTap: () => onNavigateToTab(1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _TodayScoreCard(score: today.echoScore),
          const SizedBox(height: 14),
          // "Build a better week" banner card
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFF0F7F2), Color(0xFFDDF0E4)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: LifeEchoColors.softMintBorder),
              ),
              child: Stack(
                children: [
                  const Positioned(
                    right: -4,
                    bottom: 0,
                    child: _SproutHillIllustration(width: 118, height: 102),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 112, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Build a better week',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: LifeEchoColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Compare two routines and explore small changes for tomorrow.',
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.3,
                            color: LifeEchoColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () => onNavigateToTab(2),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: LifeEchoColors.primaryGreen,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Compare weekly routines',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 6),
                                Icon(
                                  Icons.arrow_forward,
                                  size: 14,
                                  color: Colors.white,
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
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Your week',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: LifeEchoColors.textDark,
            ),
          ),
          const SizedBox(height: 10),
          // "Daily habits logged" bar chart card
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            decoration: BoxDecoration(
              color: LifeEchoColors.cardSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: LifeEchoColors.divider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daily habits logged',
                  style: TextStyle(
                    fontSize: 12,
                    color: LifeEchoColors.textMuted,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 92,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(weeklyLogs.length, (index) {
                      final DailyLog log = weeklyLogs[index];
                      final bool isSelected = index == selectedDayIndex;
                      final double normalized =
                          (log.echoScore / 100.0).clamp(0.28, 1.0);
                      final double barHeight = normalized * 66.0;
                      final Color barColor = _barColorForIndex(
                        index,
                        isSelected,
                      );

                      return Expanded(
                        child: GestureDetector(
                          onTap: () => onSelectDay(index),
                          behavior: HitTestBehavior.opaque,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 280),
                                width: 28,
                                height: barHeight,
                                decoration: BoxDecoration(
                                  color: barColor,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(7),
                                    bottom: Radius.circular(3),
                                  ),
                                  border: isSelected
                                      ? Border.all(
                                          color: LifeEchoColors.primaryGreen,
                                          width: 1.5,
                                        )
                                      : null,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                log.shortDay,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? LifeEchoColors.primaryGreen
                                      : LifeEchoColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _barColorForIndex(int index, bool isSelected) {
    if (isSelected) return LifeEchoColors.primaryGreen;
    const List<Color> palette = [
      Color(0xFFC7EBD4),
      Color(0xFF7FD1A3),
      Color(0xFF9CDCB7),
      Color(0xFF69C593),
      Color(0xFF47B37F),
      Color(0xFF198C5E),
      Color(0xFF4EB785),
    ];
    return palette[index % palette.length];
  }
}

class _GlanceCard extends StatelessWidget {
  const _GlanceCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.value,
    required this.onTap,
    this.badgeText,
    this.isPoorBadge = false,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String value;
  final VoidCallback onTap;
  final String? badgeText;
  final bool isPoorBadge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
        decoration: BoxDecoration(
          color: LifeEchoColors.cardSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: LifeEchoColors.divider),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 19),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: LifeEchoColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          value,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.bold,
                            color: LifeEchoColors.textDark,
                          ),
                        ),
                      ),
                      if (badgeText != null) ...[
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: isPoorBadge
                                ? LifeEchoColors.badgeOrangeBg
                                : LifeEchoColors.softMint,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            badgeText!,
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              color: isPoorBadge
                                  ? LifeEchoColors.badgeOrangeText
                                  : LifeEchoColors.primaryGreen,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatNum(double val) {
  return val == val.roundToDouble()
      ? val.toInt().toString()
      : val.toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');
}

class _TodayScoreCard extends StatelessWidget {
  const _TodayScoreCard({required this.score});

  final int score;

  ({String sticker, String label, Color bg, Color text}) _scoreStatus(
    int value,
  ) {
    if (value >= 85) {
      return (
        sticker: '🌟',
        label: 'Excellent',
        bg: LifeEchoColors.softMint,
        text: LifeEchoColors.primaryGreen,
      );
    }
    if (value >= 70) {
      return (
        sticker: '😊',
        label: 'Good',
        bg: LifeEchoColors.softMint,
        text: LifeEchoColors.accentGreen,
      );
    }
    if (value >= 55) {
      return (
        sticker: '🙂',
        label: 'Acceptable',
        bg: const Color(0xFFEBF5EE),
        text: LifeEchoColors.primaryGreen,
      );
    }
    if (value >= 40) {
      return (
        sticker: '😐',
        label: 'Average',
        bg: LifeEchoColors.badgeOrangeBg,
        text: LifeEchoColors.badgeOrangeText,
      );
    }
    if (value >= 25) {
      return (
        sticker: '😟',
        label: 'Poor',
        bg: LifeEchoColors.badgeOrangeBg,
        text: LifeEchoColors.badgeOrangeText,
      );
    }
    return (
      sticker: '😞',
      label: 'Terrible',
      bg: const Color(0xFFFDE8E8),
      text: const Color(0xFFB42318),
    );
  }

  @override
  Widget build(BuildContext context) {
    final status = _scoreStatus(score);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: LifeEchoColors.cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: LifeEchoColors.divider),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: status.bg,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                status.sticker,
                style: const TextStyle(fontSize: 19),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Today Score',
                  style: TextStyle(
                    fontSize: 12,
                    color: LifeEchoColors.textMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$score / 100',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: LifeEchoColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
            decoration: BoxDecoration(
              color: status.bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  status.sticker,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(width: 5),
                Text(
                  status.label,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: status.text,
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

class _SubtitleWithAccent extends StatelessWidget {
  const _SubtitleWithAccent({
    required this.text,
    this.underlineWidth = 90,
  });

  final String text;
  final double underlineWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 13.5,
            color: LifeEchoColors.textMuted,
          ),
        ),
        const SizedBox(height: 2),
        SizedBox(
          width: underlineWidth,
          height: 5,
          child: CustomPaint(painter: _OrangeBrushPainter()),
        ),
      ],
    );
  }
}

class _OrangeBrushPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = const Color(0xFFE7A977)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    final Path path = Path()
      ..moveTo(0, size.height * 0.75)
      ..quadraticBezierTo(size.width * 0.5, 0, size.width, size.height * 0.55);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SproutHillIllustration extends StatelessWidget {
  const _SproutHillIllustration({
    this.width = 110,
    this.height = 95,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(painter: _SproutHillPainter()),
    );
  }
}

class _SproutHillPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFFFE59E).withValues(alpha: 0.75),
          const Color(0xFFFFE59E).withValues(alpha: 0.0),
        ],
      ).createShader(
        Rect.fromCircle(center: Offset(w * 0.62, h * 0.36), radius: w * 0.32),
      );
    canvas.drawCircle(Offset(w * 0.62, h * 0.36), w * 0.32, glowPaint);

    final Paint backHill = Paint()..color = const Color(0xFF9AD4AE);
    final Path backPath = Path()
      ..moveTo(0, h)
      ..lineTo(0, h * 0.68)
      ..quadraticBezierTo(w * 0.52, h * 0.42, w, h * 0.60)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(backPath, backHill);

    final Paint frontHill = Paint()..color = const Color(0xFF53AD77);
    final Path frontPath = Path()
      ..moveTo(0, h)
      ..lineTo(0, h * 0.85)
      ..quadraticBezierTo(w * 0.40, h * 0.65, w * 0.88, h * 0.78)
      ..lineTo(w, h * 0.82)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(frontPath, frontHill);

    final Paint roadPaint = Paint()..color = const Color(0xFFEBD9B8);
    final Path road = Path()
      ..moveTo(w * 0.30, h)
      ..quadraticBezierTo(w * 0.55, h * 0.82, w * 0.58, h * 0.60)
      ..quadraticBezierTo(w * 0.62, h * 0.80, w * 0.56, h)
      ..close();
    canvas.drawPath(road, roadPaint);

    final Paint stemPaint = Paint()
      ..color = LifeEchoColors.accentGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.62, h * 0.54),
      Offset(w * 0.62, h * 0.35),
      stemPaint,
    );

    final Paint leafPaint = Paint()..color = const Color(0xFF69C189);
    final Path leftLeaf = Path()
      ..moveTo(w * 0.62, h * 0.42)
      ..quadraticBezierTo(w * 0.46, h * 0.36, w * 0.46, h * 0.25)
      ..quadraticBezierTo(w * 0.58, h * 0.26, w * 0.62, h * 0.42)
      ..close();
    canvas.drawPath(leftLeaf, leafPaint);

    final Paint rightLeafPaint = Paint()..color = const Color(0xFF429B65);
    final Path rightLeaf = Path()
      ..moveTo(w * 0.62, h * 0.40)
      ..quadraticBezierTo(w * 0.78, h * 0.32, w * 0.78, h * 0.22)
      ..quadraticBezierTo(w * 0.65, h * 0.24, w * 0.62, h * 0.40)
      ..close();
    canvas.drawPath(rightLeaf, rightLeafPaint);

    final Paint rayPaint = Paint()
      ..color = const Color(0xFFF3C669).withValues(alpha: 0.7)
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.62, h * 0.14),
      Offset(w * 0.62, h * 0.06),
      rayPaint,
    );
    canvas.drawLine(
      Offset(w * 0.44, h * 0.19),
      Offset(w * 0.38, h * 0.13),
      rayPaint,
    );
    canvas.drawLine(
      Offset(w * 0.80, h * 0.19),
      Offset(w * 0.86, h * 0.13),
      rayPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
