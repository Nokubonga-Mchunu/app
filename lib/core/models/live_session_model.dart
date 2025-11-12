import 'stream_config_model.dart'; // Import StreamConfig from the dedicated file

class LiveSession {
  final String id;
  final String title;
  final String description;
  final String educatorId;
  final DateTime startTime;
  final StreamConfig config;

  LiveSession({
    required this.id,
    required this.title,
    required this.description,
    required this.educatorId,
    required this.startTime,
    required this.config,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'educatorId': educatorId,
      'startTime': startTime.toIso8601String(),
      'config': config.toJson(),
    };
  }

  factory LiveSession.fromJson(Map<String, dynamic> json) {
    return LiveSession(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      educatorId: json['educatorId'] ?? '',
      startTime: DateTime.parse(json['startTime']),
      config: StreamConfig.fromJson(json['config'] ?? {}),
    );
  }
}
