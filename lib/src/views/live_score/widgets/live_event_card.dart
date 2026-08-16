import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../models/live_score_model.dart';
class LastEventCard extends StatelessWidget {
  final LastEvent event;

  const LastEventCard({
    super.key,
    required this.event,
  });
  @override
  Widget build(BuildContext context) {
    final eventText =
    event.text.isEmpty ? 'SPLENDID SHOT! FOUR RUNS!' : event.text;
    final timestampText =
    event.timestamp.isEmpty ? '2026-08-16 10:30:35.397Z' : event.timestamp;
    final eventType = event.type.isEmpty ? 'JUST NOW' : event.type.toUpperCase();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: const Color(0xFFFFC72C).withValues(alpha: 0.7),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0x0F0F172A),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.5.r),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: const _OrangeWavePainter(),
              ),
            ),
            Row(
              children: [
                // Left Vertical Orange Accent Bar
                Container(
                  width: 5.w,
                  height: 80.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF97316),
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(18.r),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                    child: Row(
                      children: [
                        // Bell Icon Avatar
                        Container(
                          width: 44.w,
                          height: 44.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFF97316),
                                Color(0xFFEA580C),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFF97316)
                                    .withValues(alpha: 0.35),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.notifications_rounded,
                            size: 22.sp,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 12.w),

                        // Center Text Content
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'LAST EVENT • $eventType',
                                style: TextStyle(
                                  color: const Color(0xFFEA580C),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 11.sp,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              SizedBox(height: 3.h),
                              Text(
                                eventText.toUpperCase(),
                                style: TextStyle(
                                  color: const Color(0xFF0F172A),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 14.5.sp,
                                  letterSpacing: 0.2,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 5.h),
                              Row(
                                children: [
                                  Icon(
                                    Icons.access_time_rounded,
                                    size: 12.sp,
                                    color: const Color(0xFF94A3B8),
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    timestampText,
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
                        ),

                        SizedBox(width: 8.w),

                        // Right 3D Run Graphic
                        const _3DEventBadge(runText: '4'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _3DEventBadge extends StatelessWidget {
  final String runText;

  const _3DEventBadge({
    required this.runText,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 55.w,
      height: 60.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Sparkle Dots
          Positioned(
            top: 2,
            left: 4,
            child: Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(
                color: Color(0xFF2563EB),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 6,
            right: 2,
            child: Container(
              width: 4,
              height: 8,
              decoration: BoxDecoration(
                color: const Color(0xFF60A5FA),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Positioned(
            bottom: 4,
            left: 2,
            child: Container(
              width: 6,
              height: 3,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // 3D Extruded Text Layers
          Text(
            runText,
            style: TextStyle(
              fontSize: 48.sp,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF1E3A8A),
              height: 1,
            ),
          ),
          Positioned(
            left: 1,
            top: 1,
            child: Text(
              runText,
              style: TextStyle(
                fontSize: 48.sp,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF1D4ED8),
                height: 1,
              ),
            ),
          ),
          Positioned(
            left: 2.5,
            top: 2.5,
            child: Text(
              runText,
              style: TextStyle(
                fontSize: 48.sp,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF2563EB),
                height: 1,
              ),
            ),
          ),
          Positioned(
            left: 3.5,
            top: 3.5,
            child: Text(
              runText,
              style: TextStyle(
                fontSize: 48.sp,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF3B82F6),
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrangeWavePainter extends CustomPainter {
  const _OrangeWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFFFF7ED),
          Color(0xFFFFEDD5),
          Color(0xFFFED7AA),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width * 0.55, size.height)
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.4,
        size.width,
        size.height * 0.65,
      )
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}