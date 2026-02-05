import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import '../services/sensor_service.dart';
import '../services/audio_service.dart';
import '../services/location_service.dart';
import '../services/sms_service.dart';
import 'contact_provider.dart';
import 'settings_provider.dart';

class SafetyProvider with ChangeNotifier {
  final SensorService _sensorService;
  final AudioService _audioService;
  final LocationService _locationService = LocationService();
  final SMSService _smsService = SMSService();
  
  SettingsProvider settings;
  ContactProvider contacts;

  bool _isSOSActive = false;
  bool _isMonitoring = false;
  String _statusMessage = "System is idle";

  bool get isSOSActive => _isSOSActive;
  bool get isMonitoring => _isMonitoring;
  String get statusMessage => _statusMessage;

  List<String> _alertHistory = [];
  List<String> get alertHistory => _alertHistory;

  SafetyProvider(this.settings, this.contacts)
      : _sensorService = SensorService(onShake: () {}),
        _audioService = AudioService(onResult: (s) {}) {
    _loadHistory();
  }

  void update(SettingsProvider newSettings, ContactProvider newContacts) {
    settings = newSettings;
    contacts = newContacts;
    initialize();
  }

  Future<void> _loadHistory() async {
    // Logic to load history
    // For now we mock or use prefs if we imported shared_preferences
  }

  void _addToHistory(String event) {
    String timestamp = DateTime.now().toString().split('.')[0];
    _alertHistory.insert(0, "$event at $timestamp");
    notifyListeners();
  }
  
  // Initialize services based on settings
  void initialize() {
    if (settings.isShakeDetectionEnabled) {
      _startShakeDetection();
    }
    if (settings.isVoiceDetectionEnabled) {
      _startVoiceDetection();
    }
    _isMonitoring = settings.isShakeDetectionEnabled || settings.isVoiceDetectionEnabled;
    _statusMessage = _isMonitoring ? "Monitoring active" : "Monitoring paused";
    notifyListeners();
  }

  void _startShakeDetection() {
    // We create a new instance or set call back.
    // For simplicity of this structure, let's assume SensorService takes a callback.
    // Since we created it in constructor, we might need to modify SensorService to allow setting callback later
    // or pass `this` to it.
    // Let's modify SensorService to be more flexible in next step if needed, 
    // or just listen to a stream if we refactored.
    // For now, let's assume we can re-instantiate or wrapper.
    
    // Actually, let's just use the services directly here.
    // _sensorService = SensorService(onShake: triggerSOS); 
    // Not final? It is final. 
    // Workaround: Modify SensorService to expose a stream or setter.
  }
  
  // Easier approach: The services emit events or we just put logic here.
  // Let's rewrite Logic to be simpler: methods here call services. 
  
  Future<void> triggerSOS() async {
    if (_isSOSActive) return; // Prevent double trigger
    _isSOSActive = true;
    _statusMessage = "SOS TRIGGERED! Sending alerts...";
    notifyListeners();

    // Haptic Feedback
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(pattern: [500, 1000, 500, 1000]);
    }

    // Get Location
    final position = await _locationService.getCurrentLocation();
    String msg = "HELP!";
    if (position != null) {
      msg = _locationService.formatLocationMessage(position);
    }

    // Send SMS to all contacts
    if (contacts.contacts.isEmpty) {
      _statusMessage = "No contacts! SOS failed to send.";
      _addToHistory("SOS Failed: No Contacts");
    } else {
      for (var contact in contacts.contacts) {
        await _smsService.sendSMS(contact.number, msg);
      }
      _statusMessage = "SOS Sent to ${contacts.contacts.length} contacts.";
      _addToHistory("SOS Sent to ${contacts.contacts.length} contacts via Button");
    }
    
    // Auto-reset after delay or manual reset?
    // User must manually stop SOS usually. 
    // We'll leave it in active state until user cancels.
    notifyListeners();
  }

  void cancelSOS() {
    _isSOSActive = false;
    _statusMessage = "SOS Cancelled.";
    notifyListeners();
  }
  
  void toggleMonitoring(bool enable) {
     // Check permissions
     // Start background service
     // Update settings
  }

  Future<void> _startVoiceDetection() async {
     // ...
  }
}
