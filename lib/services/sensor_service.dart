import 'dart:async';
import 'package:sensors_plus/sensors_plus.dart';
import 'dart:math';

class SensorService {
  StreamSubscription? _accelerometerSubscription;
  final Function onShake;
  bool _isListening = false;

  // Shake thresholds
  static const double shakeThresholdGravity = 2.7;
  static const int shakeSlopTimeMs = 500;
  static const int shakeCountResetTimeMs = 3000;

  int _shakeTimestamp = 0;
  int _shakeCount = 0;

  SensorService({required this.onShake});

  void startListening() {
    if (_isListening) return;
    
    _accelerometerSubscription = accelerometerEvents.listen((AccelerometerEvent event) {
      double gX = event.x / 9.8;
      double gY = event.y / 9.8;
      double gZ = event.z / 9.8;

      // gForce will be close to 1 when there is no movement.
      double gForce = sqrt(gX * gX + gY * gY + gZ * gZ);

      if (gForce > shakeThresholdGravity) {
        final now = DateTime.now().millisecondsSinceEpoch;
        
        // Ignore shakes too close to each other
        if (_shakeTimestamp + shakeSlopTimeMs > now) {
          return;
        }

        // Reset the shake count after 3 seconds of no shakes
        if (_shakeTimestamp + shakeCountResetTimeMs < now) {
          _shakeCount = 0;
        }

        _shakeTimestamp = now;
        _shakeCount++;

        if (_shakeCount >= 3) { // Trigger after 3 distinct shakes
          _shakeCount = 0;
          onShake();
        }
      }
    });
    
    _isListening = true;
  }

  void stopListening() {
    _accelerometerSubscription?.cancel();
    _isListening = false;
  }
}
