class LiveScoreModel {
  final String matchName;
  final String venue;
  final String battingTeam;
  final String bowlingTeam;
  final int currentInnings;
  final int target;
  final String matchStatus;
  final String statusMessage;
  final TeamScore india;
  final TeamScore australia;
  final List<String> recentBalls;
  final LastEvent? lastEvent;

  const LiveScoreModel({
    required this.matchName,
    required this.venue,
    required this.battingTeam,
    required this.bowlingTeam,
    required this.currentInnings,
    required this.target,
    required this.matchStatus,
    required this.statusMessage,
    required this.india,
    required this.australia,
    required this.recentBalls,
    this.lastEvent,
  });

  factory LiveScoreModel.fromJson(Map<String, dynamic> json) {
    return LiveScoreModel(
      matchName: json['matchName'] ?? '',
      venue: json['venue'] ?? '',
      battingTeam: json['battingTeam'] ?? '',
      bowlingTeam: json['bowlingTeam'] ?? '',
      currentInnings: json['currentInnings'] ?? 0,
      target: json['target'] ?? 0,
      matchStatus: json['matchStatus'] ?? '',
      statusMessage: json['statusMessage'] ?? '',
      india: TeamScore.fromJson(
        Map<String, dynamic>.from(json['india'] ?? {}),
      ),
      australia: TeamScore.fromJson(
        Map<String, dynamic>.from(json['australia'] ?? {}),
      ),
      recentBalls: List<String>.from(
        json['recentBalls'] ?? [],
      ),
      lastEvent: json['lastEvent'] != null
          ? LastEvent.fromJson(
              Map<String, dynamic>.from(
                json['lastEvent'],
              ),
            )
          : null,
    );
  }
}

class TeamScore {
  final String name;
  final String shortName;
  final String primaryColor;
  final int runs;
  final int wickets;
  final double overs;
  final Batter? batter1;
  final Batter? batter2;
  final Bowler? bowler;

  const TeamScore({
    required this.name,
    required this.shortName,
    required this.primaryColor,
    required this.runs,
    required this.wickets,
    required this.overs,
    this.batter1,
    this.batter2,
    this.bowler,
  });

  factory TeamScore.fromJson(Map<String, dynamic> json) {
    return TeamScore(
      name: json['name'] ?? '',
      shortName: json['shortName'] ?? '',
      primaryColor: json['primaryColor'] ?? '',
      runs: json['runs'] ?? 0,
      wickets: json['wickets'] ?? 0,
      overs: (json['overs'] ?? 0).toDouble(),
      batter1: json['batter1'] != null
          ? Batter.fromJson(
              Map<String, dynamic>.from(
                json['batter1'],
              ),
            )
          : null,
      batter2: json['batter2'] != null
          ? Batter.fromJson(
              Map<String, dynamic>.from(
                json['batter2'],
              ),
            )
          : null,
      bowler: json['bowler'] != null
          ? Bowler.fromJson(
              Map<String, dynamic>.from(
                json['bowler'],
              ),
            )
          : null,
    );
  }
}

class Batter {
  final String name;
  final int runs;
  final int balls;
  final bool isStriker;

  const Batter({
    required this.name,
    required this.runs,
    required this.balls,
    required this.isStriker,
  });

  factory Batter.fromJson(Map<String, dynamic> json) {
    return Batter(
      name: json['name'] ?? '',
      runs: json['runs'] ?? 0,
      balls: json['balls'] ?? 0,
      isStriker: json['isStriker'] ?? false,
    );
  }
}

class Bowler {
  final String name;
  final double overs;
  final int runs;
  final int wickets;

  const Bowler({
    required this.name,
    required this.overs,
    required this.runs,
    required this.wickets,
  });

  factory Bowler.fromJson(Map<String, dynamic> json) {
    return Bowler(
      name: json['name'] ?? '',
      overs: (json['overs'] ?? 0).toDouble(),
      runs: json['runs'] ?? 0,
      wickets: json['wickets'] ?? 0,
    );
  }
}

class LastEvent {
  final String type;
  final String text;
  final String timestamp;

  const LastEvent({
    required this.type,
    required this.text,
    required this.timestamp,
  });

  factory LastEvent.fromJson(Map<String, dynamic> json) {
    return LastEvent(
      type: json['type'] ?? '',
      text: json['text'] ?? '',
      timestamp: json['timestamp'] ?? '',
    );
  }
}