import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;
    
    if (user == null) {
      return const Center(
        child: Text('User not found'),
      );
    }
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue.shade100,
              child: Icon(
                Icons.person,
                size: 80,
                color: Colors.blue.shade800,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              user.isAdmin ? 'Administrator' : 'Project Manager',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 32),
            _buildInfoCard(context, user),
            const SizedBox(height: 16),
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, user) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildInfoRow(Icons.email, 'Email', user.email),
            const Divider(),
            _buildInfoRow(
              Icons.verified_user,
              'Role',
              user.isAdmin ? 'Administrator' : 'Project Manager',
            ),
            const Divider(),
            _buildInfoRow(Icons.vpn_key, 'Account ID', user.id),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.blue,
            size: 20,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        ElevatedButton.icon(
          icon: const Icon(Icons.edit),
          label: const Text('Edit Profile'),
          onPressed: () {
            // Navigate to edit profile screen
          },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          icon: const Icon(Icons.lock),
          label: const Text('Change Password'),
          onPressed: () {
            // Show change password dialog
          },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          icon: const Icon(Icons.refresh, color: Colors.blue),
          label: const Text(
            'Switch Role',
            style: TextStyle(color: Colors.blue),
          ),
          onPressed: () {
            final authProvider = Provider.of<AuthProvider>(context, listen: false);
            // Toggle between Admin and Project Manager
            if (authProvider.isAdmin) {
              _switchToProjectManager(authProvider, context);
            } else {
              _switchToAdmin(authProvider, context);
            }
          },
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            side: const BorderSide(color: Colors.blue),
          ),
        ),
      ],
    );
  }
  
  void _switchToProjectManager(AuthProvider authProvider, BuildContext context) {
    authProvider.switchToProjectManager();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Switched to Project Manager')),
    );
  }
  
  void _switchToAdmin(AuthProvider authProvider, BuildContext context) {
    authProvider.setDefaultUser(); // This sets to Admin
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Switched to Admin')),
    );
  }
}

