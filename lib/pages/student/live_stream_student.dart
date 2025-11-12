import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/live_stream_provider.dart';

// Local service to handle the missing methods
class _StudentStreamService {
  static Future<void> initializeStreaming(String userId) async {
    // Simulate initialization process
    await Future.delayed(const Duration(seconds: 1));
    if (userId.isNotEmpty) {
      // Initialization logic here
    }
  }

  static Future<void> joinSessionAsStudent(
      String sessionId, String studentId) async {
    // Simulate joining process
    await Future.delayed(const Duration(seconds: 2));
    if (sessionId.isNotEmpty && studentId.isNotEmpty) {
      // Session joining logic here
    }
  }
}

class LiveStreamStudent extends StatefulWidget {
  const LiveStreamStudent({super.key});

  @override
  State<LiveStreamStudent> createState() => _LiveStreamStudentState();
}

class _LiveStreamStudentState extends State<LiveStreamStudent> {
  @override
  void initState() {
    super.initState();
    _initializeStudent();
  }

  Future<void> _initializeStudent() async {
    try {
      // Use the local service instead of the provider
      await _StudentStreamService.initializeStreaming('student_123');
      _simulateIncomingCall();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error initializing: $e')),
        );
      }
    }
  }

  void _simulateIncomingCall() {
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        _showIncomingCallDialog();
      }
    });
  }

  void _showIncomingCallDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Incoming Call'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.video_call, size: 60, color: Colors.blue),
            SizedBox(height: 16),
            Text(
              'Mr. Smith is inviting you to join:',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'Math Live Session',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Reject', style: TextStyle(color: Colors.red)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _joinLiveSession();
            },
            child: const Text('Accept'),
          ),
        ],
      ),
    );
  }

  Future<void> _joinLiveSession() async {
    try {
      // Use the local service instead of the provider
      await _StudentStreamService.joinSessionAsStudent(
          'demo_session_123', 'student_123');

      if (mounted) {
        Navigator.pushNamed(context, '/session/viewer');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error joining session: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Stream - Student')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.video_call, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              'Ready for Live Sessions',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'You will receive notifications when educators\ninvite you to join live sessions',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _joinLiveSession,
              child: const Text('Join Test Session'),
            ),
            const SizedBox(height: 20),
            Consumer<LiveStreamProvider>(
              builder: (context, streamProvider, child) {
                return Text(
                  'Status: ${streamProvider.isActive ? 'Active' : 'Inactive'}',
                  style: TextStyle(
                    color: streamProvider.isActive ? Colors.green : Colors.grey,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
