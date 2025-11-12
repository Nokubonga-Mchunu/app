import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/live_stream_provider.dart';

class StreamControls extends StatelessWidget {
  const StreamControls({super.key});

  @override
  Widget build(BuildContext context) {
    final streamProvider = Provider.of<LiveStreamProvider>(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ControlButton(
            icon: streamProvider.isVideoEnabled
                ? Icons.videocam
                : Icons.videocam_off,
            label: 'Camera',
            onPressed: () => streamProvider.toggleVideo(),
            isActive: streamProvider.isVideoEnabled,
          ),
          _ControlButton(
            icon: streamProvider.isAudioEnabled ? Icons.mic : Icons.mic_off,
            label: 'Mic',
            onPressed: () => streamProvider.toggleAudio(),
            isActive: streamProvider.isAudioEnabled,
          ),
          _ControlButton(
            icon: Icons.cameraswitch,
            label: 'Switch',
            onPressed: () => streamProvider.switchCamera(),
          ),
          _ControlButton(
            icon: Icons.call_end,
            label: 'End',
            onPressed: () => _showEndCallDialog(context),
            isDanger: true,
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.blue),
            onSelected: (value) => _handleMenuSelection(context, value),
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(
                value: 'invite',
                child: Row(
                  children: [
                    Icon(Icons.person_add, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('Invite Students'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'record',
                child: Row(
                  children: [
                    Icon(Icons.record_voice_over, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Record Session'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showEndCallDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End Live Session?'),
        content: const Text(
            'Are you sure you want to end this live session for all participants?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Provider.of<LiveStreamProvider>(context, listen: false)
                  .endSession();
              Navigator.pop(context);
            },
            child: const Text(
              'End Session',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _handleMenuSelection(BuildContext context, String value) {
    final streamProvider =
        Provider.of<LiveStreamProvider>(context, listen: false);

    switch (value) {
      case 'invite':
        _showInviteDialog(context, streamProvider);
        break;
      case 'record':
        break;
    }
  }

  void _showInviteDialog(
      BuildContext context, LiveStreamProvider streamProvider) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Invite Students to Join',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...[
              'Student 1',
              'Student 2',
              'Student 3'
            ].map((student) => ListTile(
                  title: Text(student),
                  trailing: ElevatedButton(
                    onPressed: () {
                      streamProvider.requestStudentJoin(
                          student, 'Educator Name');
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Invitation sent to $student')),
                      );
                    },
                    child: const Text('Invite'),
                  ),
                )),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool isActive;
  final bool isDanger;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isActive = true,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(icon),
          color: isDanger
              ? Colors.red
              : isActive
                  ? Colors.blue
                  : Colors.grey,
          iconSize: 28,
          onPressed: onPressed,
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isDanger
                ? Colors.red
                : isActive
                    ? Colors.blue
                    : Colors.grey,
          ),
        ),
      ],
    );
  }
}
