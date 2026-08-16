import 'package:go_router/go_router.dart';
import 'package:live_score/src/routing/global_navigator.dart';
import 'package:live_score/src/routing/app_routes.dart';
import 'package:live_score/src/views/onboarding/onboarding_page.dart';
import '../views/live_score/widgets/block_navigation.dart';

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: AppRoutes.onboarding,
  routes: <RouteBase>[
    GoRoute(
      path: AppRoutes.onboarding,
      name: 'onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const LiveScorePage(),
    ),
  ],
);
