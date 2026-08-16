import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../models/live_score_model.dart';

class LiveMatchCard extends StatelessWidget {
  final LiveScoreModel score;

  const LiveMatchCard({
    super.key,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    final india = score.india;
    final australia = score.australia;

    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ============================================================
          // HEADER
          // ============================================================

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Text(
                'LIVE MATCHES',
                style: textTheme.titleMedium?.copyWith(
                  color: const Color(0xFF326FC7),
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.3,
                ),
              ),

              Text(
                'View All',
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF326FC7),
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          // ============================================================
          // MATCH CARD
          // ============================================================

          Container(
            width: double.infinity,
            height: 170.h,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),

              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF4A86E8),
                  Color(0xFF326FC7),
                  Color(0xFF1E4F96),
                ],
              ),

              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD9154D).withOpacity(0.20),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),

            child: Stack(
              children: [

                // ======================================================
                // BACKGROUND DECORATION
                // ======================================================

                Positioned(
                  left: -35.w,
                  top: -35.h,
                  child: _PatternCircle(
                    size: 105.w,
                  ),
                ),

                Positioned(
                  right: -35.w,
                  top: 10.h,
                  child: _PatternCircle(
                    size: 100.w,
                  ),
                ),

                Positioned(
                  left: 60.w,
                  bottom: -55.h,
                  child: _PatternCircle(
                    size: 110.w,
                  ),
                ),

                Positioned(
                  right: 60.w,
                  bottom: -55.h,
                  child: _PatternCircle(
                    size: 110.w,
                  ),
                ),

                // ======================================================
                // MATCH NAME
                // ======================================================

                Positioned(
                  left: 12.w,
                  top: 12.h,
                  child: Text(
                    score.matchName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                // ======================================================
                // FAVORITE STAR
                // ======================================================

                Positioned(
                  right: 12.w,
                  top: 10.h,
                  child: const Icon(
                    Icons.star_border_rounded,
                    color: Colors.white,
                    size: 29,
                  ),
                ),

                // ======================================================
                // LIVE BADGE
                // ======================================================

                Positioned(
                  top: 10.h,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      height: 15.h,
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.92),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          Container(
                            width: 3.w,
                            height: 3.w,
                            decoration: const BoxDecoration(
                              color: Color(0xFFD9154D),
                              shape: BoxShape.circle,
                            ),
                          ),

                          SizedBox(width: 4.w),

                          Text(
                            'LIVE',
                            style: textTheme.labelSmall?.copyWith(
                              color: const Color(0xFFD9154D),
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),


                Positioned(
                  left: 10.w,
                  top: 40.h,
                  child: _TeamLogo(
                    name: india.shortName,
                    asset: 'assets/images/IND.png',
                    isBatting: score.battingTeam.toUpperCase() == 'IND',
                  ),
                ),


                Positioned(
                  right: 10.w,
                  top: 40.h,
                  child: _TeamLogo(
                    name: australia.shortName,
                    asset: 'assets/images/AUS.png',
                    isBatting: score.battingTeam.toUpperCase() == 'AUS',
                  ),
                ),


                Positioned(
                  left: 0,
                  right: 0,
                  top: 55.h,
                  child: Column(
                    children: [

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Text(
                            '${india.runs}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 29.sp,
                              fontWeight: FontWeight.w700,
                              height: 1,
                            )
                          ),

                          SizedBox(width: 7.w),

                          Container(
                            width: 31.w,
                            height: 31.w,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                'VS',
                                style:TextStyle(
                                  color: Colors.black,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  height: 1,
                                )
                              ),
                            ),
                          ),

                          SizedBox(width: 7.w),

                          Text(
                            '${australia.runs}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 29.sp,
                              fontWeight: FontWeight.w700,
                              height: 1,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 8.h),

                      Text(
                        _getMatchStatus(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                          letterSpacing: 0.1,
                          fontSize: 8.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),


                Positioned(
                  left: 30.w,
                  right: 30.w,
                  bottom: 61.h,
                  child: Container(
                    height: 1,
                    color: Colors.white.withOpacity(0.30),
                  ),
                ),


                Positioned(
                  left: 18.w,
                  right: 18.w,
                  bottom: 31.h,
                  child: Row(
                    children: [

                      Expanded(
                        child: _MatchStat(
                          value:
                          '${india.runs}/${india.wickets}',
                          label:
                          '${india.overs.toStringAsFixed(1)} OVERS',
                        ),
                      ),

                      Container(
                        width: 1,
                        height: 20.h,
                        color: Colors.white.withOpacity(0.30),
                      ),

                      Expanded(
                        child: _MatchStat(
                          value: _runRate(),
                          label: 'RUN RATE',
                        ),
                      ),

                      Container(
                        width: 1,
                        height: 20.h,
                        color: Colors.white.withOpacity(0.30),
                      ),

                      Expanded(
                        child: _MatchStat(
                          value:
                          '${australia.runs}/${australia.wickets}',
                          label:
                          '${australia.overs.toStringAsFixed(1)} OVERS',
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  left: 18.w,
                  right: 18.w,
                  bottom: 24.h,
                  child: Container(
                    height: 1,
                    color: Colors.white.withOpacity(0.30),
                  ),
                ),

                Positioned(
                  left: 15.w,
                  right: 15.w,
                  bottom: 7.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Icon(
                        Icons.location_on_outlined,
                        color: Colors.white,
                        size: 14.sp,
                      ),

                      SizedBox(width: 4.w),

                      Flexible(
                        child: Text(
                          score.venue,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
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


  String _runRate() {
    final india = score.india;

    if (india.overs <= 0) {
      return '0.00';
    }

    final rate = india.runs / india.overs;

    return rate.toStringAsFixed(2);
  }


  String _getMatchStatus() {
    if (score.statusMessage.isNotEmpty) {
      return score.statusMessage;
    }

    return 'Live';
  }
}



class _TeamLogo extends StatelessWidget {
  final String name;
  final String asset;
  final bool isBatting;

  const _TeamLogo({
    required this.name,
    required this.asset,
    required this.isBatting,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: 65.w,
      padding: EdgeInsets.symmetric(
        vertical: 2.h,
        horizontal: 3.w,
      ),
      decoration: BoxDecoration(
        color: isBatting
            ? const Color(0xFFFFD324).withOpacity(0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(5.r),
        border: isBatting
            ? Border.all(
          color: const Color(0xFFFFD324).withOpacity(0.7),
          width: 1,
        )
            : null,
      ),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width: 47.w,
                height: 47.w,
                child: Image.asset(
                  asset,
                  fit: BoxFit.contain,
                  errorBuilder: (
                      context,
                      error,
                      stackTrace,
                      ) {
                    return Icon(
                      Icons.sports_cricket,
                      color: Colors.white,
                      size: 35.sp,
                    );
                  },
                ),
              ),

              // Batting indicator

            ],
          ),

          SizedBox(height: 2.h),

          Text(
            name,
            style: textTheme.titleMedium?.copyWith(
              color: isBatting
                  ? const Color(0xFFFFD324)
                  : Colors.white,
              fontSize: 14.sp,
              fontWeight: isBatting
                  ? FontWeight.w900
                  : FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}


class _MatchStat extends StatelessWidget {
  final String value;
  final String label;

  const _MatchStat({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Text(
          value,
          style: textTheme.bodyMedium?.copyWith(
            color: Colors.white,
            fontSize: 11.sp,
            fontWeight: FontWeight.w900,
          ),
        ),

        SizedBox(height: 2.h),

        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: Colors.white.withOpacity(0.85),
            fontSize: 7.5.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}


class _PatternCircle extends StatelessWidget {
  final double size;

  const _PatternCircle({
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
          width: 2,
        ),
      ),
    );
  }
}