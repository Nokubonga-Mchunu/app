import 'package:permission_handler/permission_handler.dart';

class CameraService {
  Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  Future<bool> requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  Future<bool> requestAllPermissions() async {
    final cameraStatus = await requestCameraPermission();
    final microphoneStatus = await requestMicrophonePermission();
    return cameraStatus && microphoneStatus;
  }

  Future<Map<String, bool>> checkPermissions() async {
    final cameraStatus = await Permission.camera.status;
    final microphoneStatus = await Permission.microphone.status;
    return {
      'camera': cameraStatus.isGranted,
      'microphone': microphoneStatus.isGranted,
    };
  }
}
