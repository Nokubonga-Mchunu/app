import 'package:flutter/foundation.dart';

class Participant {
  final String id;
  final String name;
  bool isVideoEnabled;
  bool isAudioEnabled;

  Participant({
    required this.id,
    required this.name,
    this.isVideoEnabled = true,
    this.isAudioEnabled = true,
  });
}

class LiveSession {
  final String id;
  final String title;
  final DateTime startTime;

  LiveSession({
    required this.id,
    required this.title,
    required this.startTime,
  });
}

class LiveStreamProvider with ChangeNotifier {
  bool _isVideoEnabled = true;
  bool _isAudioEnabled = true;
  bool _isFrontCamera = true;
  bool _isStreaming = false;
  bool _isActive = false; // ADDED: For student session status
  String? _currentUserId; // ADDED: To track current user
  String? _currentSessionId; // ADDED: To track current session
  LiveSession? _currentSession;
  final List<Participant> _participants = [];

  // Getters
  bool get isVideoEnabled => _isVideoEnabled;
  bool get isAudioEnabled => _isAudioEnabled;
  bool get isFrontCamera => _isFrontCamera;
  bool get isStreaming => _isStreaming;
  bool get isActive => _isActive; // ADDED: isActive getter
  LiveSession? get currentSession => _currentSession;
  List<Participant> get participants => _participants;
  String? get currentUserId => _currentUserId; // ADDED
  String? get currentSessionId => _currentSessionId; // ADDED

  // ADDED: Methods needed for student page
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
      _isActive = true;

      // Add student as participant
      addParticipant(studentId, 'Student_$studentId');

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

  // Methods
  void toggleVideo() {
    _isVideoEnabled = !_isVideoEnabled;
    notifyListeners();
  }

  void toggleAudio() {
    _isAudioEnabled = !_isAudioEnabled;
    notifyListeners();
  }

  void switchCamera() {
    _isFrontCamera = !_isFrontCamera;
    notifyListeners();
  }

  void endSession() {
    _isStreaming = false;
    _isActive = false; // ADDED: Reset isActive
    _currentSession = null;
    _currentSessionId = null; // ADDED: Reset session ID
    _participants.clear();
    notifyListeners();
  }

  void requestStudentJoin(String studentName, String educatorName) {
    // Simulate adding a student when they accept the invitation
    final studentId = 'student_${DateTime.now().millisecondsSinceEpoch}';
    addParticipant(studentId, studentName);

    // You can add additional logic here for real student joining
    if (kDebugMode) {
      print('Invitation sent to $studentName from $educatorName');
    }
  }

  void startStream(String sessionTitle) {
    _currentSession = LiveSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: sessionTitle,
      startTime: DateTime.now(),
    );
    _isStreaming = true;
    _isActive = true; // ADDED: Set isActive when streaming starts
    notifyListeners();
  }

  void stopStream() {
    _isStreaming = false;
    _isActive = false; // ADDED: Reset isActive
    _currentSession = null;
    _currentSessionId = null; // ADDED: Reset session ID
    _participants.clear();
    notifyListeners();
  }

  void addParticipant(String participantId, String participantName) {
    if (!_participants.any((p) => p.id == participantId)) {
      _participants.add(Participant(
        id: participantId,
        name: participantName,
      ));
      notifyListeners();
    }
  }

  void removeParticipant(String participantId) {
    _participants.removeWhere((p) => p.id == participantId);
    notifyListeners();
  }

  void toggleParticipantVideo(String participantId) {
    final participant = _participants.firstWhere(
      (p) => p.id == participantId,
      orElse: () => Participant(id: '', name: ''),
    );
    if (participant.id.isNotEmpty) {
      participant.isVideoEnabled = !participant.isVideoEnabled;
      notifyListeners();
    }
  }

  void toggleParticipantAudio(String participantId) {
    final participant = _participants.firstWhere(
      (p) => p.id == participantId,
      orElse: () => Participant(id: '', name: ''),
    );
    if (participant.id.isNotEmpty) {
      participant.isAudioEnabled = !participant.isAudioEnabled;
      notifyListeners();
    }
  }

  int get participantCount => _participants.length;

  // ADDED: Method to leave session as student
  Future<void> leaveSession() async {
    if (_currentUserId != null) {
      removeParticipant(_currentUserId!);
    }
    _currentSessionId = null;
    _isActive = false;
    notifyListeners();
  }
}
