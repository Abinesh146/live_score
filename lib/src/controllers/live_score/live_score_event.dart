import 'package:equatable/equatable.dart';

abstract class LiveScoreEvent extends Equatable {
  const LiveScoreEvent();

  @override
  List<Object?> get props => [];
}

class LiveScoreStarted extends LiveScoreEvent {
  const LiveScoreStarted();
}

class LiveScoreUpdated extends LiveScoreEvent {
  final Map<String, dynamic> data;

  const LiveScoreUpdated(this.data);

  @override
  List<Object?> get props => [data];
}

class LiveScoreConnectionChanged extends LiveScoreEvent {
  final bool connected;

  const LiveScoreConnectionChanged(this.connected);

  @override
  List<Object?> get props => [connected];
}

class LiveScoreStopped extends LiveScoreEvent {
  const LiveScoreStopped();
}