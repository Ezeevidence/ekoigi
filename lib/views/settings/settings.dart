// views/settings/settings_screen.dart
import 'package:eko_igi/views/settings/widgets/settingstile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_model/settings_view_model/settings_view_model.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: const SettingsContent(),
    );
  }
}

class SettingsContent extends StatelessWidget {
  const SettingsContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsViewModel>(
      builder: (context, settings, _) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Appearance Section
            const Text(
              'Appearance',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            SettingsListTile(
              title: 'Dark Mode',
              subtitle: 'Toggle dark theme',
              onTap: () {},
              trailing: Switch(
                value: settings.isDarkMode,
                onChanged: settings.toggleDarkMode,
              ),
            ),
            const Divider(),

            // Language Section
            const Text(
              'Language',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            SettingsListTile(
              title: 'Language',
              subtitle: 'Current: ${settings.selectedLanguage}',
              onTap: () => _showLanguageDialog(context),
            ),
            const Divider(),

            // Audio Settings
            const Text(
              'Audio & Visual',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            SettingsListTile(
              title: 'Auto-play Audio',
              subtitle: 'Automatically play pronunciation audio',
              onTap: () {},
              trailing: Switch(
                value: settings.enableAudioAutoPlay,
                onChanged: settings.toggleAudioAutoPlay,
              ),
            ),
            const Divider(),

            // Notifications
            const Text(
              'Notifications',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            SettingsListTile(
              title: 'Push Notifications',
              subtitle: 'Receive updates and new content alerts',
              onTap: () {},
              trailing: Switch(
                value: settings.enableNotifications,
                onChanged: settings.toggleNotifications,
              ),
            ),
            const Divider(),

            // About Section
            const Text(
              'About',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            SettingsListTile(
              title: 'About Èkó Igi',
              subtitle: 'Learn more about the app',
              onTap: () => _showAboutDialog(context),
            ),
          ],
        );
      },
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        final settings = context.read<SettingsViewModel>();
        return AlertDialog(
          title: const Text('Select Language'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('English'),
                leading: Radio(
                  value: 'English',
                  groupValue: settings.selectedLanguage,
                  onChanged: (value) {
                    settings.setLanguage(value.toString());
                    Navigator.pop(context);
                  },
                ),
              ),
              ListTile(
                title: const Text('Yoruba'),
                leading: Radio(
                  value: 'Yoruba',
                  groupValue: settings.selectedLanguage,
                  onChanged: (value) {
                    settings.setLanguage(value.toString());
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About Èkó Igi'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Èkó Igi is an educational app designed to help users learn about various trees in Yoruba culture.',
            ),
            SizedBox(height: 16),
            Text(
              'Created with ❤️ by Olaniyi Oluwaseun',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}