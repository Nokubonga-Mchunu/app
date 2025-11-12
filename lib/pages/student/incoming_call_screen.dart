import 'package:flutter/material.dart';

// Define CallRequest class directly in this file
class CallRequest {
  final String educatorName;
  final String sessionTitle;
  final String sessionId;

  CallRequest({
    required this.educatorName,
    required this.sessionTitle,
    required this.sessionId,
  });
}

class IncomingCallScreen extends StatelessWidget {
  final CallRequest request;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const IncomingCallScreen({
    super.key,
    required this.request,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 24),
            Text(
              request.educatorName,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'is requesting you to join a live session',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 48),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    FloatingActionButton(
                      onPressed: onReject,
                      backgroundColor: Colors.red,
                      child: const Icon(Icons.call_end, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    const Text('Reject', style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    FloatingActionButton(
                      onPressed: onAccept,
                      backgroundColor: Colors.green,
                      child: const Icon(Icons.video_call, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    const Text('Accept', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
