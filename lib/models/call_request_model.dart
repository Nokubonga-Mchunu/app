class CallRequest {
  final String sessionId;
  final String educatorName;
  final String educatorId;
  final String sessionTitle;
  final DateTime requestedAt;

  CallRequest({
    required this.sessionId,
    required this.educatorName,
    required this.educatorId,
    required this.sessionTitle,
    required this.requestedAt,
  });
}
