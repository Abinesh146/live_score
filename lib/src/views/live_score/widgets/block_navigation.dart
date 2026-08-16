import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../controllers/live_score/live_score_bloc.dart';
import '../../../controllers/live_score/live_score_event.dart';
import '../../../imports/core_imports.dart';
import '../../../services/live_activity_service.dart';
import '../../../services/live_score_socket_service.dart';


class LiveScorePage extends StatelessWidget {
  const LiveScorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LiveScoreBloc(
        socketService: LiveScoreSocketService(),
        liveActivityService: LiveActivityService(),
      )..add(const LiveScoreStarted()),
      child: const LiveScoreView(),
    );
  }
}