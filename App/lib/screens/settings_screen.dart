import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Theme settings
  late bool _isDarkMode;
  late bool _useSystemTheme;
  
  // Notification settings
  late bool _enableNotifications;
  late bool _enableTaskReminders;
  
  // Display settings
  late String _defaultView;
  late String _dateFormat;
  
  // Data settings
  late bool _autoSync;
  late String _syncFrequency;
  
  @override
  void initState() {
    super.initState();
    // Initialize with default values
    _isDarkMode = false;
    _useSystemTheme = true;
    _enableNotifications = true;
    _enableTaskReminders = true;
    _defaultView = 'Tasks';
    _dateFormat = 'DD/MM/YYYY';
    _autoSync = true;
    _syncFrequency = 'Every 15 minutes';
    
    // In a real app, these would be loaded from shared preferences or a settings provider
    // We'll set the dark mode based on the current theme after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _isDarkMode = Theme.of(context).brightness == Brightness.dark;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final isAdmin = authProvider.isAdmin;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionHeader('Appearance'),
          _buildSettingsCard([
            _buildSwitchTile(
              'Use system theme',
              'Automatically switch between light and dark mode',
              _useSystemTheme,
              (value) {
                setState(() {
                  _useSystemTheme = value;
                });
              },
            ),
            if (!_useSystemTheme)
              _buildSwitchTile(
                'Dark mode',
                'Enable dark theme for the app',
                _isDarkMode,
                (value) {
                  setState(() {
                    _isDarkMode = value;
                    // In a real app, this would update the app's theme
                  });
                },
              ),
          ]),
          
          const SizedBox(height: 16),
          _buildSectionHeader('Notifications'),
          _buildSettingsCard([
            _buildSwitchTile(
              'Enable notifications',
              'Receive push notifications',
              _enableNotifications,
              (value) {
                setState(() {
                  _enableNotifications = value;
                });
              },
            ),
            if (_enableNotifications) ...[
              _buildSwitchTile(
                'Task reminders',
                'Get notified about upcoming task deadlines',
                _enableTaskReminders,
                (value) {
                  setState(() {
                    _enableTaskReminders = value;
                  });
                },
              ),
            ],
          ]),
          
          const SizedBox(height: 16),
          _buildSectionHeader('Display'),
          _buildSettingsCard([
            _buildDropdownTile(
              'Default view',
              'Choose which screen to show when the app opens',
              _defaultView,
              ['Tasks', 'Projects', 'Profile'],
              (value) {
                setState(() {
                  _defaultView = value!;
                });
              },
            ),
            _buildDropdownTile(
              'Date format',
              'Choose how dates are displayed',
              _dateFormat,
              ['DD/MM/YYYY', 'MM/DD/YYYY', 'YYYY-MM-DD'],
              (value) {
                setState(() {
                  _dateFormat = value!;
                });
              },
            ),
          ]),
          
          const SizedBox(height: 16),
          _buildSectionHeader('Data Synchronization'),
          _buildSettingsCard([
            _buildSwitchTile(
              'Auto sync',
              'Automatically sync data in the background',
              _autoSync,
              (value) {
                setState(() {
                  _autoSync = value;
                });
              },
            ),
            if (_autoSync)
              _buildDropdownTile(
                'Sync frequency',
                'How often to sync data',
                _syncFrequency,
                [
                  'Every 15 minutes',
                  'Every 30 minutes',
                  'Every hour',
                  'Every 4 hours',
                ],
                (value) {
                  setState(() {
                    _syncFrequency = value!;
                  });
                },
              ),
          ]),
          
          if (isAdmin) ...[
            const SizedBox(height: 16),
            _buildSectionHeader('Admin Settings'),
            _buildSettingsCard([
              _buildActionTile(
                'User management',
                'Manage user accounts and permissions',
                Icons.people,
                () {
                  // Navigate to user management screen
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('User management not implemented yet')),
                  );
                },
              ),
              _buildActionTile(
                'System logs',
                'View system logs and activity',
                Icons.description,
                () {
                  // Navigate to logs screen
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('System logs not implemented yet')),
                  );
                },
              ),
              _buildActionTile(
                'Backup & Restore',
                'Backup or restore system data',
                Icons.backup,
                () {
                  // Show backup/restore dialog
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Backup & Restore not implemented yet')),
                  );
                },
              ),
            ]),
          ],
          
          const SizedBox(height: 16),
          _buildSectionHeader('About'),
          _buildSettingsCard([
            _buildActionTile(
              'App version',
              'v1.0.0 (Build 2023.03.15)',
              Icons.info_outline,
              () {
                // Show version info dialog
                _showAboutDialog();
              },
            ),
            _buildActionTile(
              'Terms of Service',
              'View the terms of service',
              Icons.description_outlined,
              () {
                // Show terms of service
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Terms of Service not implemented yet')),
                );
              },
            ),
            _buildActionTile(
              'Privacy Policy',
              'View the privacy policy',
              Icons.privacy_tip_outlined,
              () {
                // Show privacy policy
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Privacy Policy not implemented yet')),
                );
              },
            ),
          ]),
          
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              // Save settings
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings saved')),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Save Settings'),
          ),
          const SizedBox(height: 16),
          if (isAdmin)
            OutlinedButton(
              onPressed: () {
                // Reset to default settings
                _showResetConfirmationDialog();
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Reset to Defaults'),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey.shade600,
        ),
      ),
      value: value,
      onChanged: onChanged,
      activeColor: Colors.blue,
    );
  }

  Widget _buildDropdownTile(
    String title,
    String subtitle,
    String value,
    List<String> options,
    Function(String?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: value,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: options.map((option) {
              return DropdownMenuItem<String>(
                value: option,
                child: Text(option),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey.shade600,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task Manager',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Version: 1.0.0 (Build 2023.03.15)',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'This application is designed for Admins and Project Managers to manage tasks and projects.',
            ),
            const SizedBox(height: 16),
            Text(
              '© 2023 Your Company',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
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

  void _showResetConfirmationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Settings'),
        content: const Text(
          'Are you sure you want to reset all settings to their default values? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Reset settings logic would go here
              setState(() {
                _isDarkMode = false;
                _useSystemTheme = true;
                _enableNotifications = true;
                _enableTaskReminders = true;
                _defaultView = 'Tasks';
                _dateFormat = 'DD/MM/YYYY';
                _autoSync = true;
                _syncFrequency = 'Every 15 minutes';
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings reset to defaults')),
              );
            },
            child: const Text(
              'Reset',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

