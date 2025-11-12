class Participant {
  final String id;
  final String name;
  final String role;
  bool isVideoEnabled;
  bool isAudioEnabled;
  bool isSpeaking;
  DateTime joinedAt;

  Participant({
    required this.id,
    required this.name,
    required this.role,
    this.isVideoEnabled = true,
    this.isAudioEnabled = true,
    this.isSpeaking = false,
    required this.joinedAt,
  });
}
