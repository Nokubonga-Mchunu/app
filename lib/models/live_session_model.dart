class LiveSession {
  final String id;
  final String educatorId;
  final String title;
  final String description;
  final DateTime startTime;
  final bool isActive;
  final List<Participant> participants;
  final StreamConfig config;

  LiveSession({
    required this.id,
    required this.educatorId,
    required this.title,
    required this.description,
    required this.startTime,
    required this.isActive,
    required this.participants,
    required this.config,
  });
}

class Participant {
  final String id;
  final String name;
  final String role;
  final bool isVideoEnabled;
  final bool isAudioEnabled;
  final bool isSpeaking;
  final DateTime joinedAt;

  Participant({
    required this.id,
    required this.name,
    required this.role,
    required this.isVideoEnabled,
    required this.isAudioEnabled,
    required this.isSpeaking,
    required this.joinedAt,
  });

  Participant copyWith({
    bool? isVideoEnabled,
    bool? isAudioEnabled,
    bool? isSpeaking,
  }) {
    return Participant(
      id: id,
      name: name,
      role: role,
      isVideoEnabled: isVideoEnabled ?? this.isVideoEnabled,
      isAudioEnabled: isAudioEnabled ?? this.isAudioEnabled,
      isSpeaking: isSpeaking ?? this.isSpeaking,
      joinedAt: joinedAt,
    );
  }
}

class StreamConfig {
  final int maxParticipants;
  final bool allowStudentVideo;
  final bool recordingEnabled;
  final String streamQuality;
  final bool chatEnabled;

  StreamConfig({
    this.maxParticipants = 10,
    this.allowStudentVideo = true,
    this.recordingEnabled = false,
    this.streamQuality = '720p',
    this.chatEnabled = true,
  });
}

class CallRequest {
  final String sessionId;
  final String fromEducatorId;
  final String toStudentId;
  final String educatorName;
  final DateTime requestedAt;

  CallRequest({
    required this.sessionId,
    required this.fromEducatorId,
    required this.toStudentId,
    required this.educatorName,
    required this.requestedAt,
  });
}
