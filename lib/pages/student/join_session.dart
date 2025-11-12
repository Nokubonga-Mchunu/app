import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';

// Define LiveSession class directly in this file
class LiveSession {
  final String id;
  final String title;
  final String description;
  final String educatorId;
  final DateTime startTime;
  final List<String> participants;

  LiveSession({
    required this.id,
    required this.title,
    required this.description,
    required this.educatorId,
    required this.startTime,
    this.participants = const [],
  });
}

// Define SessionProvider directly in this file
class SessionProvider with ChangeNotifier {
  List<LiveSession> _availableSessions = [];
  LiveSession? _currentSession;

  List<LiveSession> get availableSessions => _availableSessions;
  LiveSession? get currentSession => _currentSession;

  SessionProvider() {
    // Initialize with demo sessions
    _initializeDemoSessions();
  }

  void _initializeDemoSessions() {
    _availableSessions = [
      LiveSession(
        id: '1',
        title: 'Mathematics Live Class',
        description: 'Advanced calculus and derivatives',
        educatorId: 'educator_1',
        startTime: DateTime.now().subtract(const Duration(minutes: 30)),
        participants: ['student_1', 'student_2', 'student_3'],
      ),
      LiveSession(
        id: '2',
        title: 'Physics Workshop',
        description: 'Quantum mechanics fundamentals',
        educatorId: 'educator_2',
        startTime: DateTime.now().subtract(const Duration(hours: 1)),
        participants: ['student_4', 'student_5'],
      ),
      LiveSession(
        id: '3',
        title: 'Chemistry Lab Session',
        description: 'Organic chemistry reactions',
        educatorId: 'educator_3',
        startTime: DateTime.now().subtract(const Duration(minutes: 15)),
        participants: ['student_6'],
      ),
    ];
    notifyListeners();
  }

  void joinSession(LiveSession session) {
    _currentSession = session;
    if (kDebugMode) {
      print('Joined session: ${session.title}');
    }
    notifyListeners();
  }

  void leaveSession() {
    _currentSession = null;
    notifyListeners();
  }
}

class JoinSession extends StatelessWidget {
  const JoinSession({super.key});

  @override
  Widget build(BuildContext context) {
    final sessionProvider = Provider.of<SessionProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Join Session')),
      body: sessionProvider.availableSessions.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.video_library, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No available sessions',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: sessionProvider.availableSessions.length,
              itemBuilder: (context, index) {
                final session = sessionProvider.availableSessions[index];
                return _SessionCard(session: session);
              },
            ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final LiveSession session;

  const _SessionCard({required this.session});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              session.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              session.description,
              style: TextStyle(color: Colors.grey[700]),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.people, size: 16, color: Colors.blue),
                const SizedBox(width: 4),
                Text(
                  '${session.participants.length} participants',
                  style: const TextStyle(fontSize: 14),
                ),
                const Spacer(),
                const Icon(Icons.schedule, size: 16, color: Colors.orange),
                const SizedBox(width: 4),
                Text(
                  'Started ${_formatTime(session.startTime)}',
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _joinSession(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Join Session'),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes}m ago';
    if (difference.inDays < 1) return '${difference.inHours}h ago';
    return '${difference.inDays}d ago';
  }

  void _joinSession(BuildContext context) {
    final sessionProvider =
        Provider.of<SessionProvider>(context, listen: false);
    sessionProvider.joinSession(session);

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Joined ${session.title}'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pushNamed(context, '/session/viewer');
  }
}
