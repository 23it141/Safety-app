import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../providers/settings_provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader("Safety Features"),
              SwitchListTile(
                title: const Text("Shake to SOS"),
                subtitle: const Text("Shake phone to trigger emergency alert"),
                value: settings.isShakeDetectionEnabled,
                activeColor: AppTheme.primaryColor,
                onChanged: (val) => settings.setShakeDetection(val),
              ),
              SwitchListTile(
                title: const Text("Voice Detection"),
                subtitle: const Text("Say 'Help' to trigger alert"),
                value: settings.isVoiceDetectionEnabled,
                activeColor: AppTheme.primaryColor,
                onChanged: (val) => settings.setVoiceDetection(val),
              ),
              if (settings.isShakeDetectionEnabled) ...[
                const SizedBox(height: 10),
                const Text("Shake Sensitivity"),
                Slider(
                  value: settings.shakeSensitivity,
                  min: 1.5,
                  max: 5.0,
                  divisions: 5,
                  label: settings.shakeSensitivity.toString(),
                  activeColor: AppTheme.primaryColor,
                  onChanged: (val) => settings.setShakeSensitivity(val),
                ),
              ],
              
              const SizedBox(height: 20),
              _buildSectionHeader("Account"),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text("Logout", style: TextStyle(color: Colors.red)),
                onTap: () {
                  context.read<AuthProvider>().logout();
                  context.go('/login');
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppTheme.primaryColor,
        ),
      ),
    );
  }
}
