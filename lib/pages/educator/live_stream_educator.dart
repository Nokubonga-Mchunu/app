import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/live_stream_provider.dart';
// ignore: unused_import
import '../../core/providers/camera_provider.dart';
import '../../core/services/camera_service.dart'; // ✅ ADD THIS IMPORT
import '../../core/widgets/live_stream/educator_stream_view.dart';
import '../../core/widgets/live_stream/participant_grid.dart';
import '../../core/widgets/live_stream/stream_controls.dart';

class LiveStreamEducator extends StatefulWidget {
  const LiveStreamEducator({super.key});

  @override
  State<LiveStreamEducator> createState() => _LiveStreamEducatorState();
}

class _LiveStreamEducatorState extends State<LiveStreamEducator> {
  @override
  void initState() {
    super.initState();
    _initializeStream();
  }

  Future<void> _initializeStream() async {
    final streamProvider =
        Provider.of<LiveStreamProvider>(context, listen: false);

    try {
      // Use CameraService directly instead of CameraProvider
      final cameraService = CameraService();
      await cameraService.requestAllPermissions();

      // Use startStream which exists in LiveStreamProvider
      streamProvider.startStream('Math Live Session');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error initializing stream: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Stream - Educator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.people),
            onPressed: () => _showStudentList(),
          ),
        ],
      ),
      body: const Column(
        children: [
          Expanded(flex: 2, child: EducatorStreamView()),
          Expanded(flex: 1, child: ParticipantGrid()),
          StreamControls(),
        ],
      ),
    );
  }

  void _showStudentList() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Available Students', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            ...['Student 1', 'Student 2', 'Student 3']
                .map((student) => ListTile(
                      title: Text(student),
                      trailing: ElevatedButton(
                        onPressed: () => _requestStudentJoin(student),
                        child: const Text('Request Join'),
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

  void _requestStudentJoin(String studentName) {
    final provider = Provider.of<LiveStreamProvider>(context, listen: false);
    provider.requestStudentJoin(studentName, 'Educator Name');
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Join request sent to $studentName')),
    );
  }
}
