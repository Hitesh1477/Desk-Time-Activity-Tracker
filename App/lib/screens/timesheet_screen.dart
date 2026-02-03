import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/timesheet_provider.dart';
import '../providers/auth_provider.dart';
import '../models/timesheet.dart';

class TimesheetScreen extends StatefulWidget {
  const TimesheetScreen({Key? key}) : super(key: key);

  @override
  _TimesheetScreenState createState() => _TimesheetScreenState();
}

class _TimesheetScreenState extends State<TimesheetScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch timesheet entries when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TimesheetProvider>(context, listen: false).fetchTimeEntries();
    });
  }

  @override
  Widget build(BuildContext context) {
    final timesheetProvider = Provider.of<TimesheetProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final isAdmin = authProvider.isAdmin;
    final isPM = authProvider.isProjectManager;
    
    return DefaultTabController(
      length: isAdmin || isPM ? 2 : 1,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Timesheets'),
          bottom: TabBar(
            tabs: [
              const Tab(text: 'All Entries'),
              if (isAdmin || isPM) const Tab(text: 'Pending Approval'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildTimeEntryList(timesheetProvider.timeEntries),
            if (isAdmin || isPM)
              _buildTimeEntryList(timesheetProvider.getPendingApprovalTimeEntries()),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeEntryList(List<TimeEntry> entries) {
    if (entries.isEmpty) {
      return const Center(
        child: Text('No timesheet entries found'),
      );
    }
    
    return RefreshIndicator(
      onRefresh: () async {
        await Provider.of<TimesheetProvider>(context, listen: false).fetchTimeEntries();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: entries.length,
        itemBuilder: (context, index) {
          final entry = entries[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 8.0),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: entry.approved ? Colors.green : Colors.orange,
                child: Icon(
                  entry.approved ? Icons.check : Icons.access_time,
                  color: Colors.white,
                ),
              ),
              title: Text('${entry.userName} - ${entry.hours} hours'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${entry.projectName} ${entry.taskName != null ? '- ${entry.taskName}' : ''}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  Text(
                    'Date: ${_formatDate(entry.date)}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
              trailing: entry.approved
                  ? const Chip(
                      label: Text('Approved'),
                      backgroundColor: Colors.green,
                      labelStyle: TextStyle(color: Colors.white, fontSize: 12),
                    )
                  : _buildApproveButton(entry),
              onTap: () {
                // Show timesheet entry details
                _showTimeEntryDetails(entry);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildApproveButton(TimeEntry entry) {
    final authProvider = Provider.of<AuthProvider>(context);
    final timesheetProvider = Provider.of<TimesheetProvider>(context, listen: false);
    
    if (!authProvider.isAdmin && !authProvider.isProjectManager) {
      return const Chip(
        label: Text('Pending'),
        backgroundColor: Colors.orange,
        labelStyle: TextStyle(color: Colors.white, fontSize: 12),
      );
    }
    
    return ElevatedButton(
      onPressed: () {
        timesheetProvider.approveTimeEntry(
          entry.id,
          authProvider.currentUser!.id,
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
        minimumSize: const Size(80, 36),
      ),
      child: const Text('Approve'),
    );
  }

  void _showTimeEntryDetails(TimeEntry entry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Timesheet Entry Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('User', entry.userName),
            _buildDetailRow('Project', entry.projectName),
            if (entry.taskName != null) _buildDetailRow('Task', entry.taskName!),
            _buildDetailRow('Date', _formatDate(entry.date)),
            _buildDetailRow('Hours', entry.hours.toString()),
            _buildDetailRow('Description', entry.description),
            _buildDetailRow(
              'Status',
              entry.approved ? 'Approved' : 'Pending Approval',
            ),
            if (entry.approved)
              _buildDetailRow(
                'Approved At',
                _formatDateTime(entry.approvedAt!),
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

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute}';
  }
}

