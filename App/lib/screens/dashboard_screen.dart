import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/task_provider.dart';
import '../providers/timesheet_provider.dart';
import '../models/task.dart';
import 'login_screen.dart';
import 'tasks_screen.dart';
import 'timesheet_screen.dart';
import 'projects_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart'; // Import the settings screen

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  
  @override
  void initState() {
    super.initState();
    // Fetch data when dashboard loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TaskProvider>(context, listen: false).fetchTasks();
      Provider.of<TimesheetProvider>(context, listen: false).fetchTimeEntries();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        // Instead of navigating to login screen, just reset the user
                        authProvider.setDefaultUser();
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('User reset to default Admin')),
                        );
                      },
                      child: const Text('Reset User'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    user?.name ?? 'User',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    user?.isAdmin ?? false ? 'Admin' : 'Project Manager',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text('Dashboard'),
              selected: _selectedIndex == 0,
              onTap: () {
                setState(() {
                  _selectedIndex = 0;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.task),
              title: const Text('Tasks'),
              selected: _selectedIndex == 1,
              onTap: () {
                setState(() {
                  _selectedIndex = 1;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Timesheets'),
              selected: _selectedIndex == 2,
              onTap: () {
                setState(() {
                  _selectedIndex = 2;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.folder),
              title: const Text('Projects'),
              selected: _selectedIndex == 3,
              onTap: () {
                setState(() {
                  _selectedIndex = 3;
                });
                Navigator.pop(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              selected: _selectedIndex == 4,
              onTap: () {
                setState(() {
                  _selectedIndex = 4;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              selected: _selectedIndex == 5,
              onTap: () {
                setState(() {
                  _selectedIndex = 5;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildDashboardContent();
      case 1:
        return const TasksScreen();
      case 2:
        return const TimesheetScreen();
      case 3:
        return const ProjectsScreen();
      case 4:
        return const ProfileScreen();
      case 5:
        return const SettingsScreen(); // Use the new settings screen
      default:
        return _buildDashboardContent();
    }
  }

  Widget _buildDashboardContent() {
    final taskProvider = Provider.of<TaskProvider>(context);
    final timesheetProvider = Provider.of<TimesheetProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    
    return RefreshIndicator(
      onRefresh: () async {
        await taskProvider.fetchTasks();
        await timesheetProvider.fetchTimeEntries();
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, ${authProvider.currentUser?.name ?? 'User'}!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            _buildStatusCards(taskProvider, timesheetProvider),
            const SizedBox(height: 24),
            const Text(
              'Recent Tasks',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildRecentTasks(taskProvider),
            const SizedBox(height: 24),
            if (authProvider.isAdmin || authProvider.isProjectManager)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pending Approvals',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildPendingApprovals(timesheetProvider),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCards(TaskProvider taskProvider, TimesheetProvider timesheetProvider) {
    final pendingTasks = taskProvider.getTasksByStatus(TaskStatus.pending).length;
    final inProgressTasks = taskProvider.getTasksByStatus(TaskStatus.inProgress).length;
    final completedTasks = taskProvider.getTasksByStatus(TaskStatus.completed).length;
    final pendingApprovals = timesheetProvider.getPendingApprovalTimeEntries().length;
    
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildStatusCard(
          'Pending Tasks',
          pendingTasks.toString(),
          Colors.orange,
          Icons.hourglass_empty,
        ),
        _buildStatusCard(
          'In Progress',
          inProgressTasks.toString(),
          Colors.blue,
          Icons.trending_up,
        ),
        _buildStatusCard(
          'Completed',
          completedTasks.toString(),
          Colors.green,
          Icons.check_circle,
        ),
        _buildStatusCard(
          'Pending Approvals',
          pendingApprovals.toString(),
          Colors.purple,
          Icons.approval,
        ),
      ],
    );
  }

  Widget _buildStatusCard(String title, String value, Color color, IconData icon) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: color,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentTasks(TaskProvider taskProvider) {
    if (taskProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    
    if (taskProvider.tasks.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('No tasks found'),
        ),
      );
    }
    
    // Sort tasks by creation date (newest first)
    final recentTasks = List.from(taskProvider.tasks)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    
    // Take only the first 5 tasks
    final displayTasks = recentTasks.take(5).toList();
    
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: displayTasks.length,
      itemBuilder: (context, index) {
        final task = displayTasks[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: _getTaskStatusIcon(task.status),
            title: Text(task.title),
            subtitle: Text(
              '${task.projectName} • Due: ${_formatDate(task.dueDate)}',
              style: const TextStyle(fontSize: 12),
            ),
            trailing: Text(
              task.assignedToName,
              style: const TextStyle(fontSize: 12),
            ),
            onTap: () {
              // Navigate to task details
            },
          ),
        );
      },
    );
  }

  Widget _buildPendingApprovals(TimesheetProvider timesheetProvider) {
    if (timesheetProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    
    final pendingApprovals = timesheetProvider.getPendingApprovalTimeEntries();
    
    if (pendingApprovals.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('No pending approvals'),
        ),
      );
    }
    
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: pendingApprovals.length > 3 ? 3 : pendingApprovals.length,
      itemBuilder: (context, index) {
        final entry = pendingApprovals[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: const Icon(Icons.access_time, color: Colors.orange),
            title: Text('${entry.userName} - ${entry.hours} hours'),
            subtitle: Text(
              '${entry.projectName} • ${_formatDate(entry.date)}',
              style: const TextStyle(fontSize: 12),
            ),
            trailing: ElevatedButton(
              onPressed: () {
                final authProvider = Provider.of<AuthProvider>(context, listen: false);
                timesheetProvider.approveTimeEntry(
                  entry.id,
                  authProvider.currentUser!.id,
                );
              },
              child: const Text('Approve'),
            ),
            onTap: () {
              // Navigate to timesheet details
            },
          ),
        );
      },
    );
  }

  Widget _getTaskStatusIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return const Icon(Icons.hourglass_empty, color: Colors.orange);
      case TaskStatus.inProgress:
        return const Icon(Icons.trending_up, color: Colors.blue);
      case TaskStatus.completed:
        return const Icon(Icons.check_circle, color: Colors.green);
      case TaskStatus.delayed:
        return const Icon(Icons.warning, color: Colors.red);
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

