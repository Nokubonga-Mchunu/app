import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/providers/live_stream_provider.dart';
import 'core/providers/camera_provider.dart';
import 'pages/educator/live_stream_educator.dart';
import 'pages/student/live_stream_student.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LiveStreamProvider()),
        ChangeNotifierProvider(create: (_) => CameraProvider()),
      ],
      child: MaterialApp(
        title: 'SASL Live Streaming',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const WelcomeScreen(),
        routes: {
          '/educator/live': (context) => const LiveStreamEducator(),
          '/student/live': (context) => const LiveStreamStudent(),
        },
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SASL Live Streaming')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/educator/live'),
              child: const Text('Educator Portal'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/student/live'),
              child: const Text('Student Portal'),
            ),
          ],
        ),
      ),
    );
  }
}
