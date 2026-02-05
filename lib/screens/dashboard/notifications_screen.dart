import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/safety_provider.dart';
import '../../utils/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Alert History")),
      body: Consumer<SafetyProvider>(
        builder: (context, safety, child) {
          if (safety.alertHistory.isEmpty) {
             return Center(
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Icon(Icons.notifications_off_outlined, size: 60, color: Colors.grey[400]),
                   const SizedBox(height: 16),
                   const Text("No recent alerts", style: TextStyle(color: Colors.grey)),
                 ],
               ),
             );
          }
          
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: safety.alertHistory.length,
            itemBuilder: (context, index) {
              final alert = safety.alertHistory[index];
              return Card(
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppTheme.errorColor,
                    child: Icon(Icons.warning_amber_rounded, color: Colors.white),
                  ),
                  title: Text(
                    alert.split(' at ')[0],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    alert.split(' at ').length > 1 ? alert.split(' at ')[1] : "",
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
