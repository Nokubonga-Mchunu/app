import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/live_stream_provider.dart';

class StudentStreamView extends StatelessWidget {
  const StudentStreamView({super.key});

  @override
  Widget build(BuildContext context) {
    final streamProvider = Provider.of<LiveStreamProvider>(context);

    return Column(
      children: [
        Expanded(
          flex: 3,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(12),
            ),
            child: streamProvider.currentSession != null
                ? _buildVideoStream()
                : _buildNoStreamPlaceholder(),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Your Video', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        _buildStudentVideoPreview(streamProvider),
      ],
    );
  }

  Widget _buildVideoStream() {
    return Container(
      color: Colors.grey[900],
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.videocam, size: 64, color: Colors.blue),
          SizedBox(height: 16),
          Text(
            'Live Stream Active',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          SizedBox(height: 8),
          Text(
            'Watching educator\'s stream',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildNoStreamPlaceholder() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.videocam_off, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No active stream',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentVideoPreview(LiveStreamProvider streamProvider) {
    return Container(
      width: 120,
      height: 90,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
      child: streamProvider.isVideoEnabled
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                color: Colors.blue[900],
                child: const Icon(Icons.videocam, color: Colors.white),
              ),
            )
          : const Center(child: Icon(Icons.videocam_off, color: Colors.grey)),
    );
  }
}