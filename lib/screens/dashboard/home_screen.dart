import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../providers/safety_provider.dart';
import '../../utils/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Safety Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.push('/notifications'),
          ),
        ],
      ),
      body: Consumer<SafetyProvider>(
        builder: (context, safety, child) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Status Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatusItem(Icons.mic, "Voice Scan", safety.settings.isVoiceDetectionEnabled),
                      _buildStatusItem(Icons.gesture, "Gesture", safety.settings.isShakeDetectionEnabled),
                      _buildStatusItem(Icons.location_on, "Location", true), // Always ready
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  safety.statusMessage,
                  style: TextStyle(
                    color: safety.isSOSActive ? AppTheme.errorColor : Colors.grey[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                
                // SOS Button
                Expanded(
                  child: Center(
                    child: GestureDetector(
                      onTap: () => safety.triggerSOS(),
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          color: safety.isSOSActive ? Colors.red[900] : AppTheme.errorColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.errorColor.withOpacity(0.4),
                              blurRadius: 20,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            safety.isSOSActive ? "SENT" : "SOS",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ).animate(
                        target: safety.isSOSActive ? 1 : 0,
                        onPlay: (controller) => controller.repeat(reverse: true),
                      ).scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 500.ms),
                    ),
                  ),
                ),
    
                const SizedBox(height: 40),
                
                // Quick Access text
                const Text(
                  "Tap SOS or shake device in emergency",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusItem(IconData icon, String label, bool active) {
    return Column(
      children: [
        Icon(icon, color: active ? AppTheme.successColor : Colors.grey),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: active ? Colors.black87 : Colors.grey,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
