import 'package:flutter_bloc/flutter_bloc.dart';

import '../../config/app_config.dart';
import '../../models/live_score_model.dart';
import '../../services/live_activity_service.dart';
import '../../services/live_score_socket_service.dart';

import 'live_score_event.dart';
import 'live_score_state.dart';

class LiveScoreBloc
    extends Bloc<LiveScoreEvent, LiveScoreState> {
  final LiveScoreSocketService socketService;
  final LiveActivityService liveActivityService;

  LiveScoreBloc({
    required this.socketService,
    required this.liveActivityService,
  }) : super(const LiveScoreState()) {
    on<LiveScoreStarted>(_onStarted);
    on<LiveScoreUpdated>(_onScoreUpdated);
    on<LiveScoreConnectionChanged>(
      _onConnectionChanged,
    );
    on<LiveScoreStopped>(_onStopped);
  }

  Future<void> _onStarted(
    LiveScoreStarted event,
    Emitter<LiveScoreState> emit,
  ) async {
    emit(
      state.copyWith(
        status: LiveScoreStatus.connecting,
      ),
    );

    try {
      await liveActivityService.initialize();

      socketService.connect(
     
        baseUrl: AppConfig.baseUrl,

        onScore: (data) {
          add(
            LiveScoreUpdated(data),
          );
        },

        onConnectionChanged: (connected) {
          add(
            LiveScoreConnectionChanged(
              connected,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: LiveScoreStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onScoreUpdated(
    LiveScoreUpdated event,
    Emitter<LiveScoreState> emit,
  ) async {
    try {
      final score = LiveScoreModel.fromJson(
        event.data,
      );

      emit(
        state.copyWith(
          score: score,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: LiveScoreStatus.error,
          errorMessage: e.toString(),
        ),
      );
      return;
    }

    try {
      // Update Live Activity
      await liveActivityService.update(
        event.data,
      );
    } catch (e) {
      print('Live Activity update error: $e');
    }
  }

  void _onConnectionChanged(
    LiveScoreConnectionChanged event,
    Emitter<LiveScoreState> emit,
  ) {
    emit(
      state.copyWith(
        status: event.connected
            ? LiveScoreStatus.connected
            : LiveScoreStatus.disconnected,
      ),
    );
  }

  Future<void> _onStopped(
    LiveScoreStopped event,
    Emitter<LiveScoreState> emit,
  ) async {
    socketService.disconnect();

    await liveActivityService.end();

    emit(
      const LiveScoreState(
        status: LiveScoreStatus.disconnected,
      ),
    );
  }

  @override
  Future<void> close() {
    socketService.disconnect();

    return super.close();
  }
}