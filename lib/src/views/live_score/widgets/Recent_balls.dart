import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class RecentBalls extends StatelessWidget {
  final List<String> balls;

  const RecentBalls({
    required this.balls,
  });

  Color _getBallBgColor(String ball) {
    if (ball == 'W') {
      return const Color(0xFFEF4444);
    }
    if (ball == '6') {
      return const Color(0xFF7C3AED);
    }
    if (ball == '4') {
      return const Color(0xFF2563EB);
    }
    if (ball == '0') {
      return const Color(0xFFF1F5F9);
    }
    if (ball.contains('Wd') || ball.contains('Nb') || ball.contains('B')) {
      return const Color(0xFFF97316);
    }
    return const Color(0xFF10B981);
  }

  Color _getBallTextColor(String ball) {
    if (ball == '0') {
      return const Color(0xFF64748B);
    }
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final displayBalls =
    balls.isEmpty ? const ['4', '4', '3', '2', '3', '4'] : balls;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 14.w,
        vertical: 8.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),

      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: const _RecentBallsWavePainter(),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [

                  Text(
                    'RECENT BALLS',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF0F172A),
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: displayBalls.asMap().entries.map((entry) {
                    final index = entry.key;
                    final ball = entry.value;
                    final isLatest = index == displayBalls.length - 1;

                    return Animate(
                      effects: [
                        ScaleEffect(
                          delay: Duration(milliseconds: index * 50),
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOutBack,
                        ),
                        FadeEffect(
                          delay: Duration(milliseconds: index * 50),
                          duration: const Duration(milliseconds: 180),
                        ),
                      ],
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: index == displayBalls.length - 1 ? 0 : 8.w,
                        ),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 34.w,
                              height: 34.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: _getBallBgColor(ball),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isLatest
                                      ? const Color(0xFFFFD324)
                                      : ball == '0'
                                      ? const Color(0xFFCBD5E1)
                                      : Colors.transparent,
                                  width: isLatest ? 2 : 1,
                                ),
                                boxShadow: isLatest
                                    ? [
                                  BoxShadow(
                                    color: const Color(0xFFFFC72C)
                                        .withValues(alpha: 0.5),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                                ]
                                    : [
                                  BoxShadow(
                                    color: _getBallBgColor(ball)
                                        .withValues(alpha: 0.2),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                ball,
                                style: TextStyle(
                                  color: _getBallTextColor(ball),
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w900,
                                  height: 1,
                                ),
                              ),
                            ),
                            if (isLatest)
                              Positioned(
                                top: -4,
                                right: -4,
                                child: CustomPaint(
                                  size: const Size(12, 12),
                                  painter: const _SparkleRaysPainter(),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecentBallsWavePainter extends CustomPainter {
  const _RecentBallsWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF3B82F6).withValues(alpha: 0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path1 = Path()
      ..moveTo(size.width * 0.7, 0)
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height * 0.5,
        size.width,
        size.height * 0.3,
      );

    final path2 = Path()
      ..moveTo(size.width * 0.8, 0)
      ..quadraticBezierTo(
        size.width * 0.92,
        size.height * 0.7,
        size.width,
        size.height * 0.6,
      );

    canvas.drawPath(path1, paint);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SparkleRaysPainter extends CustomPainter {
  const _SparkleRaysPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFB800)
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    // Draw 3 yellow sparkle rays radiating top-right
    canvas.drawLine(const Offset(4, 2), const Offset(8, -2), paint);
    canvas.drawLine(const Offset(8, 6), const Offset(13, 3), paint);
    canvas.drawLine(const Offset(1, 7), const Offset(3, 11), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
