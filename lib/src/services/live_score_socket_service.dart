import 'dart:async';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class LiveScoreSocketService {
  IO.Socket? _socket;
  String? _lastBaseUrl;
  void Function(Map<String, dynamic> data)? _lastOnScore;
  void Function(bool connected)? _lastOnConnectionChanged;
  Timer? _heartbeatTimer;

  bool get isConnected => _socket?.connected ?? false;

  void connect({
    required String baseUrl,
    required void Function(Map<String, dynamic> data) onScore,
    required void Function(bool connected) onConnectionChanged,
  }) {
    _lastBaseUrl = baseUrl;
    _lastOnScore = onScore;
    _lastOnConnectionChanged = onConnectionChanged;

    if (_socket != null) {
      if (!_socket!.connected) {
        _socket!.connect();
      }
      _startHeartbeat();
      return;
    }

    _socket = IO.io(
      baseUrl,
      IO.OptionBuilder()
          .setTransports(['websocket']) // websocket only to avoid polling upgrade drops
          .enableReconnection()
          .setReconnectionDelay(1000)
          .setReconnectionDelayMax(5000)
          .setReconnectionAttempts(1000)
          .enableAutoConnect()
          .build(),
    );

    _socket!.onConnect((_) {
      print('🟢 LIVE SCORE SOCKET CONNECTED');
      print('Socket ID: ${_socket!.id}');

      onConnectionChanged(true);
    });

    _socket!.onDisconnect((_) {
      print('🔴 LIVE SCORE SOCKET DISCONNECTED');

      onConnectionChanged(false);
    });

    _socket!.onConnectError((error) {
      print('❌ LIVE SCORE SOCKET ERROR: $error');

      onConnectionChanged(false);
    });

    // Backend sends this immediately after connection.
    _socket!.on('init_score', (data) {
      print('📥 INITIAL SCORE RECEIVED');

      if (data is Map) {
        onScore(
          Map<String, dynamic>.from(data),
        );
      }
    });

    // Backend sends this whenever score changes.
    _socket!.on('score_updated', (data) {
      print('⚡ LIVE SCORE UPDATED');

      if (data is Map) {
        onScore(
          Map<String, dynamic>.from(data),
        );
      }
    });

    _startHeartbeat();
  }

  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (_socket == null || !_socket!.connected) {
        print('💓 SOCKET HEARTBEAT: Feed disconnected or inactive. Reconnecting...');
        reconnect();
      }
    });
  }

  void _stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
  }

  void reconnect() {
    print('🔄 FORCING CLEAN SOCKET RESET (RE-CREATING INSTANCE)...');
    
    // 1. Dispose old socket to clear zombie states
    if (_socket != null) {
      _socket!.disconnect();
      _socket!.dispose();
      _socket = null;
    }

    // 2. Create a clean socket connection
    if (_lastBaseUrl != null && _lastOnScore != null && _lastOnConnectionChanged != null) {
      connect(
        baseUrl: _lastBaseUrl!,
        onScore: _lastOnScore!,
        onConnectionChanged: _lastOnConnectionChanged!,
      );
    }
  }

  void reconnectIfNeeded() {
    reconnect();
  }

  void disconnect() {
    _stopHeartbeat();
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
  }
}