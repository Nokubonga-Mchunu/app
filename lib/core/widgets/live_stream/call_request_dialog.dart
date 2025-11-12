import 'package:flutter/material.dart';

class CallRequestDialog extends StatelessWidget {
  final String educatorName;
  final String sessionTitle;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const CallRequestDialog({
    super.key,
    required this.educatorName,
    required this.sessionTitle,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Live Session Invitation'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.video_call, size: 64, color: Colors.blue),
          const SizedBox(height: 16),
          Text(
            '$educatorName is inviting you to join:',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            sessionTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
          const SizedBox(height: 16),
          const Text(
            'Do you want to join this live session now?',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: onReject,
          child: const Text('Later', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          onPressed: onAccept,
          child: const Text('Join Now'),
        ),
      ],
    );
  }
}
