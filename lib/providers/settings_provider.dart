import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider with ChangeNotifier {
  SharedPreferences? _prefs;

  bool _isVoiceDetectionEnabled = false;
  bool _isShakeDetectionEnabled = false;
  double _shakeSensitivity = 2.7; // Default gravity threshold
  
  bool get isVoiceDetectionEnabled => _isVoiceDetectionEnabled;
  bool get isShakeDetectionEnabled => _isShakeDetectionEnabled;
  double get shakeSensitivity => _shakeSensitivity;

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    _prefs = await SharedPreferences.getInstance();
    _isVoiceDetectionEnabled = _prefs?.getBool('voice_enabled') ?? false;
    _isShakeDetectionEnabled = _prefs?.getBool('shake_enabled') ?? false;
    _shakeSensitivity = _prefs?.getDouble('shake_sensitivity') ?? 2.7;
    notifyListeners();
  }

  Future<void> setVoiceDetection(bool enabled) async {
    _isVoiceDetectionEnabled = enabled;
    await _prefs?.setBool('voice_enabled', enabled);
    notifyListeners();
  }

  Future<void> setShakeDetection(bool enabled) async {
    _isShakeDetectionEnabled = enabled;
    await _prefs?.setBool('shake_enabled', enabled);
    notifyListeners();
  }

  Future<void> setShakeSensitivity(double value) async {
    _shakeSensitivity = value;
    await _prefs?.setDouble('shake_sensitivity', value);
    notifyListeners();
  }
}
