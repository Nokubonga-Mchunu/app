import 'package:flutter/material.dart';
import '../models/live_session_model.dart';

class SessionProvider with ChangeNotifier {
  List<LiveSession> _availableSessions = [];
  LiveSession? _joinedSession;

  List<LiveSession> get availableSessions => _availableSessions;
  LiveSession? get joinedSession => _joinedSession;

  void setAvailableSessions(List<LiveSession> sessions) {
    _availableSessions = sessions;
    notifyListeners();
  }

  void joinSession(LiveSession session) {
    _joinedSession = session;
    notifyListeners();
  }

  void leaveSession() {
    _joinedSession = null;
    notifyListeners();
  }

  void addSession(LiveSession session) {
    _availableSessions.add(session);
    notifyListeners();
  }

  void removeSession(String sessionId) {
    _availableSessions.removeWhere((session) => session.id == sessionId);
    notifyListeners();
  }
}