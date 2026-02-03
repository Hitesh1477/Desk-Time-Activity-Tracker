import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tracking_provider.dart';
import '../models/tracking.dart';

class TrackingDetailScreen extends StatefulWidget {
  final String employeeId;

  const TrackingDetailScreen({Key? key, required this.employeeId}) : super(key: key);

  @override
  _TrackingDetailScreenState createState() => _TrackingDetailScreenState();
}

class _TrackingDetailScreenState extends State<TrackingDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TrackingProvider>(context, listen: false)
          .fetchEmployeeActivities(widget.employeeId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final trackingProvider = Provider.of<TrackingProvider>(context);
    final activities = trackingProvider.getActivitiesForEmployee(widget.employeeId);
    final employee = trackingProvider.employees.firstWhere(
      (emp) => emp.id == widget.employeeId,
      orElse: () => Employee(
        id: widget.employeeId,
        name: 'Unknown',
        email: 'unknown@example.com',
        role: 'Unknown',
        totalActiveTimeToday: 0,
        totalActiveDaysThisWeek: 0,
        productivityScore: 0,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('${employee.name}\'s Activity'),
      ),
      body: trackingProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildEmployeeHeader(employee),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Divider(),
                ),
                Expanded(child: _buildActivityTable(activities)),
              ],
            ),
    );
  }

  Widget _buildEmployeeHeader(Employee employee) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.blue.shade100,
            child: Text(
              employee.name.substring(0, 1).toUpperCase(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade800,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  employee.name,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  employee.role,
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Active Today',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
              Text(
                employee.formattedActiveTime,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTable(List<TrackingActivity> activities) {
    if (activities.isEmpty) {
      return const Center(child: Text('No activity data available'));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: MaterialStateProperty.all(Colors.grey.shade200),
          columns: const [
            DataColumn(label: Text('App Name')),
            DataColumn(label: Text('Start Time')),
            DataColumn(label: Text('End Time')),
            DataColumn(label: Text('Duration')),
            DataColumn(label: Text('Category')),
          ],
          rows: activities.map((activity) {
            return DataRow(
              cells: [
                DataCell(Text(activity.appName)),
                DataCell(Text(_formatDateTime(activity.startTime))),
                DataCell(Text(_formatDateTime(activity.endTime))),
                DataCell(Text(_formatDuration(activity.durationInSeconds))),
                DataCell(
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(activity.category).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      activity.category,
                      style: TextStyle(
                        color: _getCategoryColor(activity.category),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'development':
        return Colors.blue;
      case 'design':
        return Colors.purple;
      case 'meeting':
        return Colors.orange;
      case 'communication':
        return Colors.green;
      case 'project management':
        return Colors.red;
      case 'documentation':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final remainingSeconds = seconds % 60;
    if (hours > 0) {
      return '$hours h ${minutes.toString().padLeft(2, '0')} m';
    } else {
      return '$minutes m ${remainingSeconds.toString().padLeft(2, '0')} s';
    }
  }
}