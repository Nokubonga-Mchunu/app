import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/live_stream_provider.dart';

class EducatorStreamView extends StatefulWidget {
  const EducatorStreamView({super.key});

  @override
  State<EducatorStreamView> createState() => _EducatorStreamViewState();
}

class _EducatorStreamViewState extends State<EducatorStreamView> {
  @override
  Widget build(BuildContext context) {
    final streamProvider = Provider.of<LiveStreamProvider>(context);

    return Stack(
      children: [
        Container(
          color: Colors.black,
          child: Center(
            child: streamProvider.isVideoEnabled
                ? _buildLocalVideoView()
                : _buildVideoOffPlaceholder("Your Camera"),
          ),
        ),
        Positioned(
          top: 16,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  streamProvider.currentSession?.title ?? 'Live Session',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${streamProvider.participants.length} participants',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 16,
          right: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                CircleAvatar(radius: 4, backgroundColor: Colors.white),
                SizedBox(width: 6),
                Text(
                  'LIVE',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLocalVideoView() {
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
            'Students can see your video',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoOffPlaceholder(String text) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.videocam_off, size: 64, color: Colors.grey),
        const SizedBox(height: 16),
        Text(
          text,
          style: const TextStyle(color: Colors.grey, fontSize: 16),
        ),
      ],
    );
  }
}
