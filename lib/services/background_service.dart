import 'dart:async';

class BackgroundService {
  static Future<void> initializeService() async {
    // Mock implementation for debugging
    print("BackgroundService: Mock Initialize");
  }

  @pragma('vm:entry-point')
  static void onStart(dynamic service) async {
     print("BackgroundService: Mock onStart");
  }
}
