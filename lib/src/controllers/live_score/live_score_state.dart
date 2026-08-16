import 'package:equatable/equatable.dart';

import '../../models/live_score_model.dart';

enum LiveScoreStatus {
  initial,
  connecting,
  connected,
  disconnected,
  error,
}

class LiveScoreState extends Equatable {
  final LiveScoreStatus status;
  final LiveScoreModel? score;
  final String? errorMessage;

  const LiveScoreState({
    this.status = LiveScoreStatus.initial,
    this.score,
    this.errorMessage,
  });

  LiveScoreState copyWith({
    LiveScoreStatus? status,
    LiveScoreModel? score,
    String? errorMessage,
  }) {
    return LiveScoreState(
      status: status ?? this.status,
      score: score ?? this.score,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        score,
        errorMessage,
      ];
}