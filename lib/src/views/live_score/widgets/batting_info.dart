import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../models/live_score_model.dart';
import '../../../theme/theme_constants.dart';
import '../../../extensions/context_extension.dart';

class BattingInfo extends StatelessWidget {
  final LiveScoreModel score;

  const BattingInfo({
    super.key,
    required this.score,
  });

  double _calculateEconomy(int runs, double overs) {
    if (overs <= 0) return 0;
    final wholeOvers = overs.truncate();
    final fraction = ((overs - wholeOvers) * 10).round();
    final totalBalls = (wholeOvers * 6) + fraction;
    if (totalBalls <= 0) return 0;
    return (runs / totalBalls) * 6;
  }

  String _getInitials(String name) {
    if (name.trim().isEmpty) return 'BW';
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0].substring(0, math.min(2, parts[0].length)).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final isIndiaActive = score.battingTeam.isEmpty || score.battingTeam == score.india.shortName;
    final team = isIndiaActive ? score.india : score.australia;

    final batter1 = team.batter1 ??
        const Batter(name: 'Hardik Pandya', runs: 45, balls: 22, isStriker: true);
    final batter2 = team.batter2 ??
        const Batter(name: 'Ravindra Jadeja', runs: 28, balls: 14, isStriker: false);
    final bowler = team.bowler ??
        const Bowler(name: 'Mitchell Starc', overs: 4.0, runs: 48, wickets: 2);

    final striker = batter1.isStriker ? batter1 : (batter2.isStriker ? batter2 : batter1);
    final nonStriker = striker == batter1 ? batter2 : batter1;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: const Color(0xFF2563EB).withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0x0F0F172A),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.5.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Blue Gradient Header with Dot Pattern
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 11.h,
                  ),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF1D4ED8),
                        Color(0xFF2563EB),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.sports_cricket,
                        size: 18.sp,
                        color: Colors.white,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'CURRENT BATTING & BOWLING',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.1,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned.fill(
                  child: CustomPaint(
                    painter: const _HeaderDotPatternPainter(),
                  ),
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.all(14.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Table Column Headers
                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: Text(
                          'BATTER',
                          style: TextStyle(
                            color: const Color(0xFF64748B),
                            fontWeight: FontWeight.w800,
                            fontSize: 11.sp,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          'R (B)',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: const Color(0xFF64748B),
                            fontWeight: FontWeight.w800,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          'SR',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: const Color(0xFF64748B),
                            fontWeight: FontWeight.w800,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  const Divider(height: 1, color: Color(0xFFE2E8F0)),
                  SizedBox(height: 10.h),

                  // Striker Row
                  _BatterRow(batter: striker),
                  SizedBox(height: 10.h),

                  // Non-Striker Row
                  _BatterRow(batter: nonStriker),
                  SizedBox(height: 12.h),

                  // Dotted Separator
                  const _DottedDivider(color: Color(0xFFE2E8F0)),
                  SizedBox(height: 12.h),

                  // Bowler Header
                  Row(
                    children: [
                      Icon(
                        Icons.center_focus_strong_rounded,
                        size: 16.sp,
                        color: const Color(0xFF2563EB),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        'CURRENT BOWLER',
                        style: TextStyle(
                          color: const Color(0xFF2563EB),
                          fontWeight: FontWeight.w900,
                          fontSize: 11.sp,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),

                  // Bowler Info Row
                  Row(
                    children: [
                      // Bowler Initials Avatar
                      Container(
                        width: 40.w,
                        height: 40.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF1D4ED8),
                              Color(0xFF1E40AF),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF1D4ED8).withValues(alpha: 0.3),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          _getInitials(bowler.name),
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 13.5.sp,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          bowler.name,
                          style: TextStyle(
                            color: const Color(0xFF0F172A),
                            fontWeight: FontWeight.w800,
                            fontSize: 14.5.sp,
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${bowler.wickets}-${bowler.runs} (${bowler.overs.toStringAsFixed(1)})',
                            style: TextStyle(
                              color: const Color(0xFF1D4ED8),
                              fontWeight: FontWeight.w900,
                              fontSize: 16.5.sp,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'Econ: ${_calculateEconomy(bowler.runs, bowler.overs).toStringAsFixed(2)}',
                            style: TextStyle(
                              color: const Color(0xFF64748B),
                              fontWeight: FontWeight.w500,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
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

class _BatterRow extends StatelessWidget {
  final Batter batter;

  const _BatterRow({
    required this.batter,
  });

  @override
  Widget build(BuildContext context) {
    final strikeRate = batter.balls > 0
        ? (batter.runs / batter.balls * 100).toStringAsFixed(1)
        : '0.0';

    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Row(
            children: [
              if (batter.isStriker)
                Padding(
                  padding: EdgeInsets.only(right: 4.w),
                  child: Icon(
                    Icons.star_rounded,
                    size: 15.sp,
                    color: const Color(0xFF2563EB),
                  ),
                )
              else
                SizedBox(width: 19.w),
              Expanded(
                child: Text(
                  batter.name,
                  style: TextStyle(
                    color: batter.isStriker
                        ? const Color(0xFF0F172A)
                        : const Color(0xFF334155),
                    fontWeight:
                        batter.isStriker ? FontWeight.w800 : FontWeight.w600,
                    fontSize: 13.5.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            '${batter.runs} (${batter.balls})',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: batter.isStriker
                  ? const Color(0xFF0F172A)
                  : const Color(0xFF334155),
              fontWeight: batter.isStriker ? FontWeight.w800 : FontWeight.w600,
              fontSize: 13.5.sp,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            strikeRate,
            textAlign: TextAlign.right,
            style: TextStyle(
              color: const Color(0xFF2563EB),
              fontWeight: batter.isStriker ? FontWeight.w800 : FontWeight.w600,
              fontSize: 13.5.sp,
            ),
          ),
        ),
      ],
    );
  }
}

class _HeaderDotPatternPainter extends CustomPainter {
  const _HeaderDotPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    const double spacing = 6;
    const double radius = 1.2;

    final startX = size.width * 0.5;
    for (double x = startX; x < size.width; x += spacing) {
      for (double y = 4; y < size.height - 4; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DottedDivider extends StatelessWidget {
  final Color color;

  const _DottedDivider({
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final boxWidth = constraints.maxWidth;
        const dashWidth = 3.0;
        const dashSpace = 3.0;
        final count = (boxWidth / (dashWidth + dashSpace)).floor();
        return Flex(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
          children: List.generate(count, (_) {
            return SizedBox(
              width: dashWidth,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color),
              ),
            );
          }),
        );
      },
    );
  }
}

