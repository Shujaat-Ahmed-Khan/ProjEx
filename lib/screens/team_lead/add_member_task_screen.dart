import 'package:flutter/material.dart';
import '../../widgets/team_lead_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Setup Tasks Screen - Define work breakdown and assign tasks
///
/// Features:
/// - Manual task entry form
/// - Task list review
/// - Bulk import functionality
/// - Team members overview
/// - Automatic task numbering
class SetupTasksScreen extends StatefulWidget {
  const SetupTasksScreen({super.key});

  @override
  State<SetupTasksScreen> createState() => _SetupTasksScreenState();
}

class _SetupTasksScreenState extends State<SetupTasksScreen> {
  final _formKey = GlobalKey<FormState>();
  final _taskDescriptionController = TextEditingController();

  String _selectedAssignee = 'Select Member';
  String _selectedPriority = 'high';
  String _selectedDependency = 'No Dependencies';

  // Mock team members
  final List<Map<String, String>> _teamMembers = [
    {'name': 'Shujaat (Lead)', 'initials': 'SK', 'color': 'blue'},
    {'name': 'Abdul Rehman', 'initials': 'AR', 'color': 'green'},
  ];

  // Mock existing tasks
  final List<Map<String, dynamic>> _tasks = [
    {
      'id': 1,
      'description': 'Initialize Repository & Environment',
      'assignee': 'Shujaat (You)',
      'priority': 'high',
      'dependencies': [],
    },
    {
      'id': 2,
      'description': 'Create API Endpoints for Auth',
      'assignee': 'Sarah Lee',
      'priority': 'high',
      'dependencies': [1],
    },
    {
      'id': 3,
      'description': 'Design Login Screen UI',
      'assignee': 'John Doe',
      'priority': 'medium',
      'dependencies': [],
    },
  ];

  @override
  void dispose() {
    _taskDescriptionController.dispose();
    super.dispose();
  }

  void _addTask() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _tasks.add({
          'id': _tasks.length + 1,
          'description': _taskDescriptionController.text,
          'assignee': _selectedAssignee,
          'priority': _selectedPriority,
          'dependencies': _selectedDependency == 'No Dependencies'
              ? []
              : [_selectedDependency],
        });
      });
      _taskDescriptionController.clear();
      setState(() {
        _selectedAssignee = 'Select Member';
        _selectedPriority = 'high';
        _selectedDependency = 'No Dependencies';
      });
      _formKey.currentState!.reset();
    }
  }

  void _finishSetup() {
    // TODO: Save tasks to backend
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Task plan saved successfully!')),
    );
    Navigator.pushNamed(context, Routes.teamLeadProjects);
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return AppTheme.statusError;
      case 'medium':
        return AppTheme.statusWarning;
      case 'low':
        return AppTheme.chartMuted;
      default:
        return AppTheme.chartMuted;
    }
  }

  Color _getPriorityBgColor(String priority) {
    switch (priority) {
      case 'high':
        return AppTheme.errorLight;
      case 'medium':
        return AppTheme.warningLight;
      case 'low':
        return AppTheme.backgroundLight;
      default:
        return AppTheme.backgroundLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TeamLeadLayout(
      currentRoute: Routes.addMemberAndTask,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Setup Tasks',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(left: 15),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Al-fateh mart billing system',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Define work breakdown and assign tasks to team members.',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.statusSuccess.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppTheme.statusSuccess.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 16,
                        color: AppTheme.statusSuccess,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Project Created',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.statusSuccess,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Main Grid Layout
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Main Column (Left - 2/3 width)
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      // Add Task Form
                      Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: AppTheme.cardBackground,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.borderColor),
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Add Task',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Task Description
                              TextFormField(
                                controller: _taskDescriptionController,
                                decoration: InputDecoration(
                                  labelText: 'Task Description',
                                  hintText: 'Enter task description...',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: AppTheme.borderColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: AppTheme.borderColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: AppTheme.primaryBlue,
                                    ),
                                  ),
                                  filled: true,
                                  fillColor: AppTheme.backgroundLight,
                                ),
                                maxLines: 3,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a task description';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 15),

                              // Assign To and Priority Row
                              Row(
                                children: [
                                  // Assign To
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      value: _selectedAssignee,
                                      decoration: InputDecoration(
                                        labelText: 'Assign To',
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppTheme.borderColor,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppTheme.borderColor,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppTheme.primaryBlue,
                                          ),
                                        ),
                                        filled: true,
                                        fillColor: AppTheme.backgroundLight,
                                      ),
                                      items:
                                          [
                                            'Select Member',
                                            'Shujaat (You)',
                                            'Sarah Lee',
                                            'John Doe',
                                            'Abdul Rehman',
                                          ].map((String value) {
                                            return DropdownMenuItem<String>(
                                              value: value,
                                              child: Text(value),
                                            );
                                          }).toList(),
                                      onChanged: (String? newValue) {
                                        setState(() {
                                          _selectedAssignee = newValue!;
                                        });
                                      },
                                      validator: (value) {
                                        if (value == 'Select Member') {
                                          return 'Please select a team member';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 15),

                                  // Priority
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      value: _selectedPriority,
                                      decoration: InputDecoration(
                                        labelText: 'Priority',
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppTheme.borderColor,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppTheme.borderColor,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppTheme.primaryBlue,
                                          ),
                                        ),
                                        filled: true,
                                        fillColor: AppTheme.backgroundLight,
                                      ),
                                      items: [
                                        DropdownMenuItem(
                                          value: 'high',
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: AppTheme.statusError,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Text('High'),
                                            ],
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: 'medium',
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: AppTheme.statusWarning,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Text('Medium'),
                                            ],
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: 'low',
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: AppTheme.chartMuted,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Text('Low'),
                                            ],
                                          ),
                                        ),
                                      ],
                                      onChanged: (String? newValue) {
                                        setState(() {
                                          _selectedPriority = newValue!;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),

                              // Dependencies
                              DropdownButtonFormField<String>(
                                value: _selectedDependency,
                                decoration: InputDecoration(
                                  labelText: 'Dependencies',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: AppTheme.borderColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: AppTheme.borderColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: AppTheme.primaryBlue,
                                    ),
                                  ),
                                  filled: true,
                                  fillColor: AppTheme.backgroundLight,
                                ),
                                items:
                                    [
                                      'No Dependencies',
                                      'Task 1',
                                      'Task 2',
                                      'Task 3',
                                    ].map((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    _selectedDependency = newValue!;
                                  });
                                },
                              ),
                              const SizedBox(height: 20),

                              // Add Task Button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: _addTask,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.primaryBlue,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    elevation: 4,
                                    shadowColor: AppTheme.primaryBlue
                                        .withOpacity(0.2),
                                  ),
                                  child: Text(
                                    'Add Task',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Task List Review
                      Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: AppTheme.cardBackground,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.borderColor),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Added Tasks (${_tasks.length})',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 15),

                            // Task List
                            ..._tasks.map(
                              (task) => Container(
                                padding: const EdgeInsets.all(15),
                                margin: const EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: AppTheme.backgroundLight,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    // Task Number
                                    Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: AppTheme.backgroundLight,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '${task['id']}',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12,
                                            color: AppTheme.textSecondary,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),

                                    // Task Info
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            task['description'],
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: AppTheme.textPrimary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            'Assigned to: ${task['assignee']}',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: AppTheme.chartMuted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Priority Badge
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: _getPriorityBgColor(
                                          task['priority'],
                                        ),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        task['priority'].toUpperCase(),
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: _getPriorityColor(
                                            task['priority'],
                                          ),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 30),

                // Side Column (Right - 1/3 width)
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      // Bulk Import
                      Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: AppTheme.cardBackground,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.borderColor),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bulk Import',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Upload Box
                            Container(
                              padding: const EdgeInsets.all(30),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppTheme.borderColor,
                                  width: 2,
                                  style: BorderStyle.solid,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.upload_file,
                                    size: 32,
                                    color: AppTheme.textSecondary,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Upload Excel / CSV',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: AppTheme.textTertiary,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    'Drag & drop or click',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.chartMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 15),

                            // Download Template
                            Center(
                              child: TextButton(
                                onPressed: () {
                                  // TODO: Download template
                                },
                                child: Text(
                                  'Download Template',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppTheme.primaryBlue,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Team Members
                      Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: AppTheme.cardBackground,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.borderColor),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Team Members',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textPrimary,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    // TODO: Navigate to manage team
                                  },
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    '+ Manage',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: AppTheme.primaryBlue,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),

                            // Team Members List
                            ..._teamMembers.map(
                              (member) => Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        color: member['color'] == 'blue'
                                            ? AppTheme.primaryBlue
                                            : AppTheme.statusSuccess,
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      child: Center(
                                        child: Text(
                                          member['initials']!,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      member['name']!,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: AppTheme.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Finish Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _finishSetup,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.statusSuccess,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 4,
                            shadowColor: AppTheme.statusSuccess.withOpacity(
                              0.2,
                            ),
                          ),
                          child: Text(
                            'Finish & Save Plan',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
