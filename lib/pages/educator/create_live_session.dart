import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/stream_config_model.dart';
import '../../core/providers/live_stream_provider.dart';

class CreateLiveSession extends StatefulWidget {
  const CreateLiveSession({super.key});

  @override
  State<CreateLiveSession> createState() => _CreateLiveSessionState();
}

class _CreateLiveSessionState extends State<CreateLiveSession> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _selectedQuality = '720p';
  bool _allowStudentVideo = true;
  bool _recordingEnabled = false;
  bool _chatEnabled = true;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Live Session'),
        actions: [
          IconButton(
            icon: const Icon(Icons.video_call),
            onPressed: _createSession,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Session Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a session title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description (Optional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              _buildSettingsSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Stream Settings',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: _selectedQuality,
          decoration: const InputDecoration(
            labelText: 'Stream Quality',
            border: OutlineInputBorder(),
          ),
          items: ['360p', '480p', '720p', '1080p']
              .map((quality) => DropdownMenuItem(
                    value: quality,
                    child: Text(quality),
                  ))
              .toList(),
          onChanged: (value) => setState(() => _selectedQuality = value!),
        ),
        const SizedBox(height: 16),
        SwitchListTile(
          title: const Text('Allow Student Video'),
          subtitle: const Text('Students can enable their cameras'),
          value: _allowStudentVideo,
          onChanged: (value) => setState(() => _allowStudentVideo = value),
        ),
        SwitchListTile(
          title: const Text('Enable Recording'),
          subtitle: const Text('Record the session for later viewing'),
          value: _recordingEnabled,
          onChanged: (value) => setState(() => _recordingEnabled = value),
        ),
        SwitchListTile(
          title: const Text('Enable Chat'),
          subtitle: const Text('Allow participants to chat during session'),
          value: _chatEnabled,
          onChanged: (value) => setState(() => _chatEnabled = value),
        ),
      ],
    );
  }

  Future<void> _createSession() async {
    if (!_formKey.currentState!.validate()) return;

    final streamProvider =
        Provider.of<LiveStreamProvider>(context, listen: false);
    // ignore: unused_local_variable
    final config = StreamConfig(
      streamQuality: _selectedQuality,
      allowStudentVideo: _allowStudentVideo,
      recordingEnabled: _recordingEnabled,
      chatEnabled: _chatEnabled,
    );

    try {
      // Use startStream instead of createSession since createSession doesn't exist
      streamProvider.startStream(_titleController.text);

      // Alternative: If you want to use the full session creation, add createSession to LiveStreamProvider
      // await streamProvider.createSession(
      //   title: _titleController.text,
      //   description: _descriptionController.text,
      //   educatorId: 'educator_123',
      //   config: config,
      // );

      if (mounted) {
        Navigator.pushNamed(context, '/educator/live');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error creating session: $e')),
        );
      }
    }
  }
}
