import 'package:live_activities/live_activities.dart';
import 'package:live_activities/models/alert_config.dart';
import 'package:live_activities/models/live_activity_file.dart';

class LiveActivityService {
  final LiveActivities _liveActivities = LiveActivities();

  String? _activityId;

  Future<void> initialize() async {
    try {
      await _liveActivities.init(
        appGroupId: 'group.com.abinesh.livescore',
      );
      await _liveActivities.endAllActivities();
      print('Live Activity service initialized & cleared stale activities');
    } catch (e) {
      print('Live Activity init warning: $e');
    }
  }

  Future<void> start(Map<String, dynamic> score) async {
    try {
      await _liveActivities.endAllActivities();
      final data = _buildActivityData(score);
      const activityIdTag = 'live_score_match';

      final returnedId = await _liveActivities.createActivity(
        activityIdTag,
        data,
        iOSEnableRemoteUpdates: false,
      );
      _activityId = returnedId ?? activityIdTag;

      print('Live Activity started with ID: $_activityId');
    } catch (e) {
      print('Live Activity start warning: $e');
    }
  }

  Future<void> update(Map<String, dynamic> score) async {
    try {
      final data = _buildActivityData(score);

      print('================ LIVE ACTIVITY UPDATE ================');
      print('IND Runs: ${data['indiaRuns']}');
      print('IND Wickets: ${data['indiaWickets']}');
      print('IND Overs: ${data['indiaOvers']}');
      print('AUS Runs: ${data['australiaRuns']}');
      print('AUS Wickets: ${data['australiaWickets']}');
      print('AUS Overs: ${data['australiaOvers']}');
      print('Status: ${data['statusMessage']}');
      print('========================================================');

      final india = Map<String, dynamic>.from(score['india'] ?? {});
      final australia = Map<String, dynamic>.from(score['australia'] ?? {});

      final alertConfig = AlertConfig(
        title: score['statusMessage'] ?? 'Live Score Update',
        body: '${india['shortName'] ?? 'IND'} ${india['runs'] ?? 0}/${india['wickets'] ?? 0} vs ${australia['shortName'] ?? 'AUS'} ${australia['runs'] ?? 0}/${australia['wickets'] ?? 0}',
      );

      if (_activityId != null) {
        try {
          await _liveActivities.updateActivity(
            _activityId!,
            data,
            alertConfig: alertConfig,
          );
        } catch (_) {
          await start(score);
        }
      } else {
        await start(score);
      }

      print('✅ Live Activity update completed');
    } catch (e, stackTrace) {
      print('⚠️ Live Activity update warning: $e');
      print(stackTrace);
    }
  }

  Future<void> end() async {
    try {
      if (_activityId == null) {
        return;
      }

      await _liveActivities.endActivity(
        _activityId!,
      );

      print('Live Activity ended');
      _activityId = null;
    } catch (e) {
      print('Live Activity end warning: $e');
    }
  }

  Map<String, dynamic> _buildActivityData(
    Map<String, dynamic> score,
  ) {
    final india = Map<String, dynamic>.from(
      score['india'] ?? {},
    );

    final australia = Map<String, dynamic>.from(
      score['australia'] ?? {},
    );

    final lastEvent = score['lastEvent'] != null
        ? Map<String, dynamic>.from(
            score['lastEvent'],
          )
        : <String, dynamic>{};

    final isIndiaBatting = score['battingTeam'] == 'IND';
    final battingTeamData = isIndiaBatting ? india : australia;
    final bowlingTeamData = isIndiaBatting ? australia : india;

    final batter1 = Map<String, dynamic>.from(battingTeamData['batter1'] ?? {});
    final batter2 = Map<String, dynamic>.from(battingTeamData['batter2'] ?? {});
    final bowler = Map<String, dynamic>.from(bowlingTeamData['bowler'] ?? {});

    return {
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'matchName': '${score['matchName'] ?? ''}',
      'venue': '${score['venue'] ?? ''}',
      'battingTeam': '${score['battingTeam'] ?? ''}',
      'bowlingTeam': '${score['bowlingTeam'] ?? ''}',
      'matchStatus': '${score['matchStatus'] ?? ''}',
      'statusMessage': '${score['statusMessage'] ?? ''}',
      'target': int.tryParse('${score['target']}') ?? 0,

      'indiaName': '${india['shortName'] ?? 'IND'}',
      'indiaRuns': int.tryParse('${india['runs']}') ?? 0,
      'indiaWickets': int.tryParse('${india['wickets']}') ?? 0,
      'indiaOvers': double.tryParse('${india['overs']}') ?? 0.0,
      'indiaLogo': LiveActivityFileFromAsset.image(
        'assets/images/IND.png',
        imageOptions: LiveActivityImageFileOptions(

        ),
      ),
      'centerLogo': LiveActivityFileFromAsset.image(
        'assets/images/disney+hotstar.png',
        imageOptions: LiveActivityImageFileOptions(

        ),
      ),
      'australiaDynamicLogo': LiveActivityFileFromAsset.image(
        'assets/images/AUS.png',
      ),
      'australiaName': '${australia['shortName'] ?? 'AUS'}',
      'australiaRuns': int.tryParse('${australia['runs']}') ?? 0,
      'australiaWickets': int.tryParse('${australia['wickets']}') ?? 0,
      'australiaOvers': double.tryParse('${australia['overs']}') ?? 0.0,
      'australiaLogo': LiveActivityFileFromAsset.image(
        'assets/images/AUS.png',
        imageOptions: LiveActivityImageFileOptions(
        ),
      ),

      'bowlerName': '${bowler['name'] ?? ''}',
      'bowlerOvers': double.tryParse('${bowler['overs']}') ?? 0.0,
      'bowlerRuns': int.tryParse('${bowler['runs']}') ?? 0,
      'bowlerWickets': int.tryParse('${bowler['wickets']}') ?? 0,

      'batter1Name': '${batter1['name'] ?? ''}',
      'batter1Runs': int.tryParse('${batter1['runs']}') ?? 0,
      'batter1Balls': int.tryParse('${batter1['balls']}') ?? 0,
      'batter1IsStriker': batter1['isStriker'] ?? false,

      'batter2Name': '${batter2['name'] ?? ''}',
      'batter2Runs': int.tryParse('${batter2['runs']}') ?? 0,
      'batter2Balls': int.tryParse('${batter2['balls']}') ?? 0,
      'batter2IsStriker': batter2['isStriker'] ?? false,

      'recentBalls': (score['recentBalls'] as List?)?.join(',') ?? '',

      'lastEventType': '${lastEvent['type'] ?? ''}',
      'lastEventText': '${lastEvent['text'] ?? ''}',
    };
  }
}