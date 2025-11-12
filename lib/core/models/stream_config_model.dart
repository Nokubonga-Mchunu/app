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
