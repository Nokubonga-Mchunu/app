import 'package:flutter/foundation.dart';

// Add StreamConfig class directly in this file to fix the import issues
class StreamConfig {
  final int maxParticipants;
  final bool allowStudentVideo;
  final bool recordingEnabled;
  final String streamQuality;
  final bool chatEnabled;
  final bool screenShareEnabled;

  StreamConfig({
    this.maxParticipants = 10,
    this.allowStudentVideo = true,
    this.recordingEnabled = false,
    this.streamQuality = '720p',
    this.chatEnabled = true,
    this.screenShareEnabled = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'maxParticipants': maxParticipants,
      'allowStudentVideo': allowStudentVideo,
      'recordingEnabled': recordingEnabled,
      'streamQuality': streamQuality,
      'chatEnabled': chatEnabled,
      'screenShareEnabled': screenShareEnabled,
    };
  }

  factory StreamConfig.fromJson(Map<String, dynamic> json) {
    return StreamConfig(
      maxParticipants: json['maxParticipants'] ?? 10,
      allowStudentVideo: json['allowStudentVideo'] ?? true,
      recordingEnabled: json['recordingEnabled'] ?? false,
      streamQuality: json['streamQuality'] ?? '720p',
      chatEnabled: json['chatEnabled'] ?? true,
      screenShareEnabled: json['screenShareEnabled'] ?? true,
    );
  }
}

class LiveStreamProvider with ChangeNotifier {
  StreamConfig? _currentStream;
  List<StreamParticipant> _participants = [];
  bool _isActive = false;
  String? _currentUserId;
  String? _currentSessionId;

  StreamConfig? get currentStream => _currentStream;
  List<StreamParticipant> get participants => _participants;
  bool get isActive => _isActive;
  String? get currentUserId => _currentUserId;
  String? get currentSessionId => _currentSessionId;

  // Add these missing methods
  Future<void> initializeStreaming(String userId) async {
    _currentUserId = userId;
    _isActive = false;

    // Simulate initialization process
    await Future.delayed(const Duration(seconds: 1));

    if (kDebugMode) {
      print('Streaming initialized for student: $userId');
    }

    notifyListeners();
  }

  Future<void> joinSessionAsStudent(String sessionId, String studentId) async {
    try {
      _currentSessionId = sessionId;
      _currentUserId = studentId;

      // Create a default stream configuration
      _currentStream = StreamConfig(
        maxParticipants: 20,
        allowStudentVideo: true,
        recordingEnabled: true,
        streamQuality: '720p',
        chatEnabled: true,
        screenShareEnabled: true,
      );

      // Add student as participant
      _participants.add(StreamParticipant(
        userId: studentId,
        username: 'Student_$studentId',
        isVideoEnabled: true,
        isAudioEnabled: true,
        isHost: false,
      ));

      _isActive = true;

      // Simulate joining process
      await Future.delayed(const Duration(seconds: 2));

      if (kDebugMode) {
        print('Student $studentId joined session: $sessionId');
      }

      notifyListeners();
    } catch (e) {
      _isActive = false;
      rethrow;
    }
  }

  // Your existing methods
  void startStream(StreamConfig config) {
    _currentStream = config;
    _isActive = true;
    _participants = [];

    // Add host as first participant
    _participants.add(StreamParticipant(
      userId: 'host',
      username: 'Host',
      isVideoEnabled: true,
      isAudioEnabled: true,
      isHost: true,
    ));

    notifyListeners();
  }

  void stopStream() {
    _currentStream = null;
    _isActive = false;
    _participants.clear();
    _currentSessionId = null;
    notifyListeners();
  }

  void addParticipant(StreamParticipant participant) {
    _participants.add(participant);
    notifyListeners();
  }

  void removeParticipant(String userId) {
    _participants.removeWhere((participant) => participant.userId == userId);
    notifyListeners();
  }

  void updateParticipantVideo(String userId, bool isVideoEnabled) {
    final index = _participants.indexWhere((p) => p.userId == userId);
    if (index != -1) {
      _participants[index] = _participants[index].copyWith(
        isVideoEnabled: isVideoEnabled,
      );
      notifyListeners();
    }
  }

  void updateParticipantAudio(String userId, bool isAudioEnabled) {
    final index = _participants.indexWhere((p) => p.userId == userId);
    if (index != -1) {
      _participants[index] = _participants[index].copyWith(
        isAudioEnabled: isAudioEnabled,
      );
      notifyListeners();
    }
  }

  // Method to leave session as student
  Future<void> leaveSession() async {
    if (_currentUserId != null) {
      removeParticipant(_currentUserId!);
    }
    _currentSessionId = null;
    _isActive = false;
    notifyListeners();
  }
}

class StreamParticipant {
  final String userId;
  final String username;
  final bool isVideoEnabled;
  final bool isAudioEnabled;
  final bool isHost;

  StreamParticipant({
    required this.userId,
    required this.username,
    required this.isVideoEnabled,
    required this.isAudioEnabled,
    this.isHost = false,
  });

  StreamParticipant copyWith({
    String? userId,
    String? username,
    bool? isVideoEnabled,
    bool? isAudioEnabled,
    bool? isHost,
  }) {
    return StreamParticipant(
      userId: userId ?? this.userId,
      username: username ?? this.username,
      isVideoEnabled: isVideoEnabled ?? this.isVideoEnabled,
      isAudioEnabled: isAudioEnabled ?? this.isAudioEnabled,
      isHost: isHost ?? this.isHost,
    );
  }
}
