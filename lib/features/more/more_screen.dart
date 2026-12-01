import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المزيد'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildOption(context, Icons.location_on_rounded, 'مواقيت الصلاة'),
          // _buildOption(context, Icons.compass_calibration_rounded, 'القبلة'),
          _buildOption(context, Icons.notifications_active_rounded, 'الإشعارات والتنبيهات'),
          _buildOption(context, Icons.settings_rounded, 'الإعدادات'),
          _buildOption(context, Icons.info_outline_rounded, 'عن التطبيق'),
        ],
      ),
    );
  }

  Widget _buildOption(BuildContext context, IconData icon, String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF0F766E)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        onTap: () {},
      ),
    );
  }
}
