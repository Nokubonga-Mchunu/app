import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/live_stream_provider.dart';

class ParticipantGrid extends StatelessWidget {
  const ParticipantGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final streamProvider = Provider.of<LiveStreamProvider>(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Participants (${streamProvider.participants.length})',
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const Spacer(),
              const Icon(Icons.people, color: Colors.blue),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: streamProvider.participants.isEmpty
                ? const Center(
                    child: Text(
                      'No participants yet',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: streamProvider.participants.length,
                    itemBuilder: (context, index) {
                      final participant = streamProvider.participants[index];
                      return _ParticipantTile(participant: participant);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ParticipantTile extends StatelessWidget {
  final Participant participant;

  const _ParticipantTile({required this.participant});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(8)),
              ),
              child: participant.isVideoEnabled
                  ? const Center(
                      child: Icon(Icons.videocam, color: Colors.blue))
                  : Center(
                      child: CircleAvatar(
                        backgroundColor: Colors.blue[100],
                        child: Text(
                          participant.name[0].toUpperCase(),
                          style: const TextStyle(color: Colors.blue),
                        ),
                      ),
                    ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  participant.name,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(width: 4),
                participant.isAudioEnabled
                    ? const Icon(Icons.mic, size: 12, color: Colors.green)
                    : const Icon(Icons.mic_off, size: 12, color: Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
