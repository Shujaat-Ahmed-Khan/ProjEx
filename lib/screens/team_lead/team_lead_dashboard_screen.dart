import 'package:flutter/material.dart';
import '../../widgets/team_lead_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Team Lead Dashboard Screen
/// Shows overview with stats, tasks, active projects, and activity feed
class TeamLeadDashboardScreen extends StatelessWidget {
  const TeamLeadDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TeamLeadLayout(
      currentRoute: Routes.teamLeadDashboard,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good Morning, Shujaat Khan!',
                      style: TextStyle(
                        fontSize: 29,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Here\'s an overview of your projects and assigned tasks.',
                      style: TextStyle(
                        fontSize: 15,
                        color: AppTheme.textSecondary,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, Routes.createProject);
                  },
                  icon: const Icon(Icons.add, size: 20),
                  label: const Text('Create Project'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Stats Cards
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.work_outline,
                    value: '3',
                    label: 'Active Projects',
                    color: AppTheme.primaryBlue,
                    bgColor: AppTheme.infoLight,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _StatCard(
                    icon: Icons.task_outlined,
                    value: '12',
                    label: 'Team Tasks',
                    color: AppTheme.accentOrange,
                    bgColor: AppTheme.warningLight,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _StatCard(
                    icon: Icons.access_time,
                    value: '2',
                    label: 'Upcoming Deadlines',
                    color: AppTheme.accentPurpleAlt,
                    bgColor: AppTheme.accentPurpleVeryLight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // My Assigned Tasks
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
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
                        'My Assigned Tasks',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                          fontFamily: 'Inter',
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _TaskCardMini(
                          title: 'Review Backend API Endpoints',
                          priority: 'High Priority',
                          priorityColor: AppTheme.errorBright,
                          priorityBg: AppTheme.errorLight,
                          dueText: 'Due Today',
                        ),
                        const SizedBox(width: 15),
                        _TaskCardMini(
                          title: 'Approve Pull Request #42',
                          priority: 'Medium',
                          priorityColor: AppTheme.warningBright,
                          priorityBg: AppTheme.warningLight,
                          dueText: 'Due Tomorrow',
                        ),
                        const SizedBox(width: 15),
                        Container(
                          width: 250,
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: AppTheme.backgroundVeryLight,
                            border: Border.all(
                              color: AppTheme.borderColor,
                              style: BorderStyle.solid,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              '+ Assign Self',
                              style: TextStyle(
                                color: AppTheme.chartMuted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Split Section: Projects & Activity
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Active Projects
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Active Projects',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 15),
                      _ProjectCard(
                        title: 'E-Commerce App (FYP)',
                        dueDate: 'Nov 20, 2025',
                        members: 5,
                        progress: 0.75,
                      ),
                      const SizedBox(height: 15),
                      _ProjectCard(
                        title: 'Internal Dashboard',
                        dueDate: 'Dec 15, 2025',
                        members: 3,
                        progress: 0.30,
                        progressColor: AppTheme.accentOrange,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),

                // Activity Feed
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.borderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recent Activity',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 15),
                        _ActivityItem(
                          user: 'Sarah',
                          action: 'completed task',
                          detail: '#T12 Login UI',
                          time: '2 hours ago',
                        ),
                        const SizedBox(height: 15),
                        _ActivityItem(
                          user: 'You',
                          action: 'pushed code to',
                          detail: 'GitHub/main',
                          time: '4 hours ago',
                          dotColor: AppTheme.accentOrange,
                        ),
                      ],
                    ),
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

// Stat Card Widget
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  final Color bgColor;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
              fontFamily: 'Inter',
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }
}

// Task Card Mini Widget
class _TaskCardMini extends StatelessWidget {
  final String title;
  final String priority;
  final Color priorityColor;
  final Color priorityBg;
  final String dueText;

  const _TaskCardMini({
    required this.title,
    required this.priority,
    required this.priorityColor,
    required this.priorityBg,
    required this.dueText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppTheme.backgroundVeryLight,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: priorityBg,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              priority,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: priorityColor,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
              fontFamily: 'Inter',
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.access_time, size: 14, color: AppTheme.textSecondary),
              const SizedBox(width: 5),
              Text(
                dueText,
                style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Project Card Widget
class _ProjectCard extends StatelessWidget {
  final String title;
  final String dueDate;
  final int members;
  final double progress;
  final Color progressColor;

  const _ProjectCard({
    required this.title,
    required this.dueDate,
    required this.members,
    required this.progress,
    this.progressColor = AppTheme.primaryBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Due: $dueDate • $members Members',
                  style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: progressColor.withOpacity(0.3),
                width: 4,
              ),
            ),
            child: Center(
              child: Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: progressColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Activity Item Widget
class _ActivityItem extends StatelessWidget {
  final String user;
  final String action;
  final String detail;
  final String time;
  final Color dotColor;

  const _ActivityItem({
    required this.user,
    required this.action,
    required this.detail,
    required this.time,
    this.dotColor = AppTheme.primaryBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 10,
          height: 10,
          margin: const EdgeInsets.only(top: 5),
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textDark,
                    fontFamily: 'Inter',
                  ),
                  children: [
                    TextSpan(
                      text: user,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: ' $action '),
                    TextSpan(
                      text: detail,
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                time,
                style: TextStyle(fontSize: 12, color: AppTheme.chartMuted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
