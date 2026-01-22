import 'package:flutter/material.dart';
import '../../widgets/team_lead_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Task Model
class Task {
  final String id;
  final String title;
  final String description;
  final String assignee;
  final String priority;
  final String status;

  const Task({
    required this.id,
    required this.title,
    required this.description,
    required this.assignee,
    required this.priority,
    required this.status,
  });
}

/// Manage Task Screen - View and manage all tasks in a grid layout
///
/// Features:
/// - Task grid with cards
/// - Filter chips for status and priority
/// - Add new task card
/// - Task cards with priority indicators and status badges
/// - Click to edit tasks
class ManageTaskScreen extends StatefulWidget {
  const ManageTaskScreen({super.key});

  @override
  State<ManageTaskScreen> createState() => _ManageTaskScreenState();
}

class _ManageTaskScreenState extends State<ManageTaskScreen> {
  String _selectedFilter = 'all';

  final List<Task> _tasks = [
    const Task(
      id: '#T12',
      title: 'Integrate Stripe Payment Gateway',
      description:
          'Implement Stripe API for credit card processing. Ensure PCI compliance.',
      assignee: 'JD',
      priority: 'high',
      status: 'progress',
    ),
    const Task(
      id: '#T13',
      title: 'Fix Login Session Timeout Bug',
      description:
          'Users are getting logged out randomly after 5 minutes. Check token refresh logic.',
      assignee: 'JS',
      priority: 'medium',
      status: 'pending',
    ),
    const Task(
      id: '#T08',
      title: 'Update Readme.md Documentation',
      description: 'Add instructions for local environment setup and API keys.',
      assignee: 'AB',
      priority: 'low',
      status: 'done',
    ),
    const Task(
      id: '#T14',
      title: 'Database Schema Migration',
      description:
          'Migrate User table to include new role fields. Backup data before running script.',
      assignee: 'MK',
      priority: 'high',
      status: 'pending',
    ),
  ];

  List<Task> get _filteredTasks {
    if (_selectedFilter == 'all') return _tasks;
    if (_selectedFilter == 'high')
      return _tasks.where((t) => t.priority == 'high').toList();
    if (_selectedFilter == 'progress')
      return _tasks.where((t) => t.status == 'progress').toList();
    if (_selectedFilter == 'completed')
      return _tasks.where((t) => t.status == 'done').toList();
    return _tasks;
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return AppTheme.textSecondary;
      case 'progress':
        return AppTheme.primaryBlue;
      case 'done':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'progress':
        return 'In Progress';
      case 'done':
        return 'Completed';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TeamLeadLayout(
      currentRoute: Routes.manageTask,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumb
            Row(
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Projects',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: AppTheme.textSecondary,
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'E-Commerce App',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: AppTheme.textSecondary,
                ),
                Text(
                  'Manage Tasks',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),

            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Manage Tasks',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Add, edit, or remove tasks for E-Commerce App.',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 25),

            // Filters
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                FilterChip(
                  label: const Text('All Tasks'),
                  selected: _selectedFilter == 'all',
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = 'all';
                    });
                  },
                  backgroundColor: _selectedFilter == 'all'
                      ? AppTheme.primaryBlue
                      : AppTheme.cardBackground,
                  labelStyle: TextStyle(
                    color: _selectedFilter == 'all'
                        ? Colors.white
                        : AppTheme.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: _selectedFilter == 'all'
                          ? AppTheme.primaryBlue
                          : AppTheme.borderColor,
                    ),
                  ),
                ),
                FilterChip(
                  label: const Text('High Priority'),
                  selected: _selectedFilter == 'high',
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = 'high';
                    });
                  },
                  backgroundColor: _selectedFilter == 'high'
                      ? AppTheme.primaryBlue
                      : AppTheme.cardBackground,
                  labelStyle: TextStyle(
                    color: _selectedFilter == 'high'
                        ? Colors.white
                        : AppTheme.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: _selectedFilter == 'high'
                          ? AppTheme.primaryBlue
                          : AppTheme.borderColor,
                    ),
                  ),
                ),
                FilterChip(
                  label: const Text('In Progress'),
                  selected: _selectedFilter == 'progress',
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = 'progress';
                    });
                  },
                  backgroundColor: _selectedFilter == 'progress'
                      ? AppTheme.primaryBlue
                      : AppTheme.cardBackground,
                  labelStyle: TextStyle(
                    color: _selectedFilter == 'progress'
                        ? Colors.white
                        : AppTheme.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: _selectedFilter == 'progress'
                          ? AppTheme.primaryBlue
                          : AppTheme.borderColor,
                    ),
                  ),
                ),
                FilterChip(
                  label: const Text('Completed'),
                  selected: _selectedFilter == 'completed',
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = 'completed';
                    });
                  },
                  backgroundColor: _selectedFilter == 'completed'
                      ? AppTheme.primaryBlue
                      : AppTheme.cardBackground,
                  labelStyle: TextStyle(
                    color: _selectedFilter == 'completed'
                        ? Colors.white
                        : AppTheme.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: _selectedFilter == 'completed'
                          ? AppTheme.primaryBlue
                          : AppTheme.borderColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Tasks Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 280,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 1.2,
              ),
              itemCount: _filteredTasks.length + 1, // +1 for add new card
              itemBuilder: (context, index) {
                if (index == 0) {
                  // Add New Task Card
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, Routes.addMemberAndTask);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.backgroundVeryLight,
                        border: Border.all(
                          color: AppTheme.borderColor,
                          width: 2,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add,
                            size: 40,
                            color: AppTheme.textSecondary,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Add New Task',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final task = _filteredTasks[index - 1];
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, Routes.editTask);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBackground,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.borderColor),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              task.id,
                              style: TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: _getPriorityColor(task.priority),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  task.priority.toUpperCase(),
                                  style: TextStyle(
                                    color: _getPriorityColor(task.priority),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Title
                        Text(
                          task.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),

                        // Description
                        Expanded(
                          child: Text(
                            task.description,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textSecondary,
                              height: 1.4,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        // Footer
                        const SizedBox(height: 15),
                        Divider(color: AppTheme.borderColor),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 12,
                                  backgroundColor: AppTheme.borderColor,
                                  child: Text(
                                    task.assignee,
                                    style: TextStyle(
                                      color: AppTheme.textSecondary,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  task.assignee,
                                  style: TextStyle(
                                    color: AppTheme.textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: _getStatusColor(
                                  task.status,
                                ).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                _getStatusText(task.status),
                                style: TextStyle(
                                  color: _getStatusColor(task.status),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
