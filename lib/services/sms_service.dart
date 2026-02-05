import 'package:permission_handler/permission_handler.dart';

enum SmsStatus { sent, failed }

class SMSService {
  Future<bool> checkPermission() async {
    if (await Permission.sms.isGranted) {
      return true;
    }
    final status = await Permission.sms.request();
    return status.isGranted;
  }

  Future<SmsStatus> sendSMS(String phoneNumber, String message) async {
    bool hasPermission = await checkPermission();
    if (!hasPermission) return SmsStatus.failed;

    // Mock sending
    print("MOCK SMS SENT to $phoneNumber: $message");
    return SmsStatus.sent; 
  }
}
