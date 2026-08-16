import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:live_score/src/views/live_score/widgets/Recent_balls.dart';
import 'package:live_score/src/views/live_score/widgets/homepage-header.dart';
import 'package:live_score/src/views/live_score/widgets/live_event_card.dart';
import 'package:live_score/src/views/live_score/widgets/livecard.dart';
import 'package:live_score/src/views/live_score/widgets/sportscategorybar.dart';

import '../../controllers/live_score/live_score_bloc.dart';
import '../../controllers/live_score/live_score_event.dart';
import '../../controllers/live_score/live_score_state.dart';
import '../../services/live_score_socket_service.dart';
import '../../services/live_activity_service.dart';
import '../../models/live_score_model.dart';
import './widgets/batting_info.dart';
import '../../theme/theme_constants.dart';
import '../../extensions/context_extension.dart';

enum CelebrationType { none, four, six, wicket }

bool get _isTesting {
  if (kIsWeb) return false;
  try {
    return Platform.environment.containsKey('FLUTTER_TEST');
  } catch (_) {
    return false;
  }
}

class LiveScoreView extends StatefulWidget {
  const LiveScoreView();

  @override
  State<LiveScoreView> createState() => LiveScoreViewState();
}

class LiveScoreViewState extends State<LiveScoreView>
    with WidgetsBindingObserver {
  CelebrationType _celebrationType = CelebrationType.none;
  String _celebrationText = '';
  String? _lastEventTimestamp;
  Timer? _celebrationTimer;
  StreamSubscription<InternetStatus>? _connectivitySubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _connectivitySubscription =
        InternetConnection().onStatusChange.listen((status) {
      if (status == InternetStatus.connected) {
        if (mounted) {
          print('🌐 INTERNET RESTORED: TRIGGERING LIVE SOCKET RECONNECT');
          context.read<LiveScoreBloc>().socketService.reconnect();
        }
      }
    });
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    _celebrationTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {

      context.read<LiveScoreBloc>().socketService.reconnect();
    }
  }

  void _triggerCelebration(CelebrationType type, String text) {
    _celebrationTimer?.cancel();
    setState(() {
      _celebrationType = type;
      _celebrationText = text;
    });

    _celebrationTimer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        setState(() {
          _celebrationType = CelebrationType.none;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: DecoratedBox(
        decoration: BoxDecoration(color: Colors.white),
        child: Stack(
          children: [
            BlocListener<LiveScoreBloc, LiveScoreState>(
              listenWhen: (previous, current) =>
                  previous.score?.lastEvent != current.score?.lastEvent,
              listener: (context, state) {
                final lastEvent = state.score?.lastEvent;
                if (lastEvent != null &&
                    lastEvent.timestamp != _lastEventTimestamp) {
                  _lastEventTimestamp = lastEvent.timestamp;
                  final typeStr = lastEvent.type.toUpperCase();
                  final textStr = lastEvent.text.toUpperCase();

                  if (typeStr.contains('WICKET') ||
                      textStr.contains('WICKET') ||
                      textStr.contains('OUT ')) {
                    _triggerCelebration(CelebrationType.wicket, lastEvent.text);
                  } else if (typeStr.contains('SIX') ||
                      textStr.contains('SIX') ||
                      textStr.contains('6 RUNS')) {
                    _triggerCelebration(CelebrationType.six, lastEvent.text);
                  } else if (typeStr.contains('FOUR') ||
                      textStr.contains('FOUR') ||
                      textStr.contains('4 RUNS')) {
                    _triggerCelebration(CelebrationType.four, lastEvent.text);
                  }
                }
              },
              child: BlocBuilder<LiveScoreBloc, LiveScoreState>(
                builder: (context, state) {
                  if (state.status == LiveScoreStatus.error) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 48.sp,
                              color: context.colors.error,
                            ),
                            SizedBox(height: AppSpacing.md),
                            Text(
                              state.errorMessage ?? 'Something went wrong',
                              textAlign: TextAlign.center,
                              style: context.textTheme.bodyLarge,
                            ),
                            SizedBox(height: AppSpacing.md),
                            ElevatedButton.icon(
                              onPressed: () {
                                context
                                    .read<LiveScoreBloc>()
                                    .socketService
                                    .reconnectIfNeeded();
                              },
                              icon: const Icon(Icons.refresh),
                              label: const Text('Reconnect'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (state.score == null) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CircularProgressIndicator(),
                          SizedBox(height: AppSpacing.md),
                          Text(
                            'Connecting to live score feed...',
                            style: context.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    );
                  }

                  final score = state.score!;

                  return RefreshIndicator(
                    onRefresh: () async {
                      context
                          .read<LiveScoreBloc>()
                          .socketService
                          .reconnectIfNeeded();
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      children: [
                        homepageheader(),
                        Sportscategorybar(
                          selectedindex: 1,
                          onChnaged: (index) {
                            print('Selected sport :${index}');
                          },
                        ),

                        SizedBox(height: AppSpacing.md),

                        LiveMatchCard(
                          score: score,
                        ),

                        SizedBox(height: AppSpacing.md),

                        // Recent balls
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: RecentBalls(
                            balls: score.recentBalls,
                          ),
                        ),

                        SizedBox(height: AppSpacing.md),


                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: BattingInfo(
                            score: score,
                          ),
                        ),

                        SizedBox(height: AppSpacing.md),

                        if (score.lastEvent != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: LastEventCard(
                              event: score.lastEvent!,
                            ),
                          ),

                        SizedBox(height: AppSpacing.md),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Celebration overlay
          ],
        ),
      ),
    );
  }
}

class _ConfettiParticle {
  double x;
  double y;
  double vx;
  double vy;
  double size;
  Color color;
  double rotation;
  double rotationSpeed;

  _ConfettiParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.size,
    required this.color,
    required this.rotation,
    required this.rotationSpeed,
  });
}

class _ConfettiWidget extends StatefulWidget {
  final Color primaryColor;
  final Color secondaryColor;

  const _ConfettiWidget({
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  State<_ConfettiWidget> createState() => _ConfettiWidgetState();
}

class _ConfettiWidgetState extends State<_ConfettiWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_ConfettiParticle> _particles = [];
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..addListener(() {
        setState(() {
          _updateParticles();
        });
      });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initParticles();
      _controller.repeat();
    });
  }

  void _initParticles() {
    final size = MediaQuery.sizeOf(context);
    final colors = [
      widget.primaryColor,
      widget.secondaryColor,
      const Color(0xFFF9CD05), // IPL Gold Yellow
      Colors.white,
      Colors.cyanAccent,
      Colors.pinkAccent,
    ];

    for (int i = 0; i < 60; i++) {
      _particles.add(
        _ConfettiParticle(
          x: _random.nextDouble() * size.width,
          y: -20 - _random.nextDouble() * 100,
          vx: (_random.nextDouble() * 4) - 2,
          vy: _random.nextDouble() * 5 + 3,
          size: _random.nextDouble() * 8 + 4,
          color: colors[_random.nextInt(colors.length)],
          rotation: _random.nextDouble() * math.pi * 2,
          rotationSpeed: (_random.nextDouble() * 0.2) - 0.1,
        ),
      );
    }
  }

  void _updateParticles() {
    final size = MediaQuery.sizeOf(context);
    for (final p in _particles) {
      p.x += p.vx;
      p.y += p.vy;
      p.rotation += p.rotationSpeed;

      if (p.y > size.height) {
        p.y = -20;
        p.x = _random.nextDouble() * size.width;
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ConfettiPainter(particles: _particles),
      size: Size.infinite,
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  final List<_ConfettiParticle> particles;

  _ConfettiPainter({required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (final p in particles) {
      paint.color = p.color;
      canvas.save();
      canvas.translate(p.x, p.y);
      canvas.rotate(p.rotation);

      if (p.size.toInt().isEven) {
        canvas.drawRect(
          Rect.fromCenter(
              center: Offset.zero, width: p.size, height: p.size * 0.6),
          paint,
        );
      } else {
        canvas.drawCircle(Offset.zero, p.size / 2, paint);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
