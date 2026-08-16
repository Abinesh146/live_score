import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live_score/src/imports/core_imports.dart';
import 'package:live_score/src/views/onboarding/Widgets/slidetoopenbutton.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
        body: Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
            top: 70,
            right: 0,
            left: 0,
            child: Image.asset(
              'assets/images/Definetly-not.png',
              fit: BoxFit.contain,
              alignment: Alignment.topCenter,
            )),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Image.asset('assets/images/Dhoni.png',
              fit: BoxFit.contain, alignment: Alignment.bottomCenter),
        ),
        Positioned.fill(
            child: DecoratedBox(
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
              Colors.transparent,
              Colors.transparent,
              Colors.black.withOpacity(0.15),
              Colors.black.withOpacity(0.50),
              Colors.black,
            ],
                        stops: const [
              0.0,
              0.45,
              0.60,
              0.78,
              1.0,
            ])))),
        Positioned.fill(
            child: DecoratedBox(
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
              Colors.blue.withOpacity(0.5),
              Colors.transparent,
              Colors.transparent,
              Colors.transparent,
              Colors.transparent,
            ],
                        stops: const [
              0.0,
              0.45,
              0.60,
              0.78,
              1.0,
            ])))),
        SafeArea(
            child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Stay Ahead of Every Match Day!',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white.withOpacity(0.8),
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 20),
                Slidetoopenbutton(onCompleted: () {
                  context.go(AppRoutes.home);
                })
              ],
            ),
          ),
        ))
      ],
    ));
  }
}
