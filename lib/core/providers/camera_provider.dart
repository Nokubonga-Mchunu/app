import 'package:flutter/foundation.dart';

class CameraProvider with ChangeNotifier {
  bool _isCameraEnabled = true;
  bool _isFrontCamera = true;
  double _zoomLevel = 1.0;
  bool _flashEnabled = false;

  // Getters
  bool get isCameraEnabled => _isCameraEnabled;
  bool get isFrontCamera => _isFrontCamera;
  double get zoomLevel => _zoomLevel;
  bool get flashEnabled => _flashEnabled;

  // Methods
  void toggleCamera() {
    _isCameraEnabled = !_isCameraEnabled;
    notifyListeners();
  }

  void switchCamera() {
    _isFrontCamera = !_isFrontCamera;
    notifyListeners();
  }

  void setZoomLevel(double level) {
    _zoomLevel = level.clamp(1.0, 5.0);
    notifyListeners();
  }

  void toggleFlash() {
    _flashEnabled = !_flashEnabled;
    notifyListeners();
  }

  void resetCamera() {
    _isCameraEnabled = true;
    _isFrontCamera = true;
    _zoomLevel = 1.0;
    _flashEnabled = false;
    notifyListeners();
  }
}
