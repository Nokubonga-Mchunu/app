class AppConstants {
  static const String appName = 'SASL Live Streaming';
  static const String appVersion = '1.0.0';
  
  // API Endpoints
  static const String baseUrl = 'https://your-api-domain.com';
  static const String signalingServer = 'http://your-signaling-server:3000';
  
  // Stream Quality Options
  static const List<String> streamQualities = ['360p', '480p', '720p', '1080p'];
  
  // Session Limits
  static const int maxParticipants = 20;
  static const int sessionDurationHours = 4;
  
  // Timeouts
  static const int callRequestTimeout = 30000; // 30 seconds
  static const int connectionTimeout = 10000; // 10 seconds
}