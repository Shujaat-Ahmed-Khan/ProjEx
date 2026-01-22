import 'package:flutter/material.dart';
import '../../widgets/team_member_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Member Project Dashboard Screen
/// Matches member project dashboard.html
class MemberProjectDashboardScreen extends StatelessWidget {
  const MemberProjectDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TeamMemberLayout(
      currentRoute: Routes.memberDashboard,
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              children: [
                // Header
                const _ProjectHeader(),
                const SizedBox(height: 30),

                // Stats Row
                const _StatsRow(),
                const SizedBox(height: 30),

                // Content Grid
                LayoutBuilder(
                  builder: (context, constraints) {
                    bool isWide = constraints.maxWidth > 1000;
                    if (isWide) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 2, child: const _MyTasksColumn()),
                          const SizedBox(width: 30),
                          Expanded(flex: 1, child: const _SideColumn()),
                        ],
                      );
                    } else {
                      return Column(
                        children: [
                          const _MyTasksColumn(),
                          const SizedBox(height: 30),
                          const _SideColumn(),
                        ],
                      );
                    }
                  },
                ),
              ],
            ),
          ),

          // Chat FAB
          Positioned(
            bottom: 30,
            right: 30,
            child: FloatingActionButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Opens Project-Level Chat Drawer'),
                  ),
                );
              },
              backgroundColor: AppTheme.primaryBlue,
              child: Stack(
                children: [
                  const Icon(Icons.chat_bubble_outline),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectHeader extends StatelessWidget {
  const _ProjectHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'E-Commerce App (FYP)',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(width: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.successLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Active',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.successDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                'Full-stack e-commerce platform with AI recommendation engine. Hosted on Firebase with Flutter frontend.',
                style: TextStyle(fontSize: 15, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        OutlinedButton.icon(
          onPressed: () {
            // Open GitHub
          },
          icon: const Icon(Icons.code, size: 18),
          label: const Text('GitHub Repo'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppTheme.textTertiary,
            side: BorderSide(color: AppTheme.borderLight),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          children: [
            Expanded(
              child: _StatCard(label: 'My Assigned Tasks', value: '8'),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _StatCard(
                label: 'Pending',
                value: '3',
                valueColor: Colors.orange,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _StatCard(
                label: 'Completed',
                value: '5',
                valueColor: Colors.green,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _StatCard(
                label: 'My Contribution',
                value: '12%',
                subText: 'Of total project',
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final String? subText;

  const _StatCard({
    required this.label,
    required this.value,
    this.valueColor,
    this.subText,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppTheme.textPrimary,
            ),
          ),
          if (subText != null)
            Text(
              subText!,
              style: TextStyle(fontSize: 12, color: AppTheme.statusSuccess),
            ),
        ],
      ),
    );
  }
}

class _MyTasksColumn extends StatelessWidget {
  const _MyTasksColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Pending Tasks Card
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.borderColor),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'My Pending Tasks',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    TextButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, Routes.myTaskList),
                      child: const Text('View All Tasks'),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: AppTheme.borderColor),
              _TaskRow(
                title: 'Fix Login Session Timeout Bug',
                priority: 'Medium',
                priorityColor: AppTheme.warningLight,
                priorityTextColor: AppTheme.warningDark,
                dueDate: 'Due Tomorrow',
                onTap: () =>
                    Navigator.pushNamed(context, Routes.memberTaskDetail),
              ),
              Divider(height: 1, color: AppTheme.borderColor),
              _TaskRow(
                title: 'Setup Database Schema',
                priority: 'High',
                priorityColor: AppTheme.errorLight,
                priorityTextColor: AppTheme.errorDark,
                dueDate: 'Due Nov 18',
                onTap: () =>
                    Navigator.pushNamed(context, Routes.memberTaskDetail),
              ),
              Divider(height: 1, color: AppTheme.borderColor),
              _TaskRow(
                title: 'API Documentation',
                priority: 'Medium',
                priorityColor: AppTheme.warningLight,
                priorityTextColor: AppTheme.warningDark,
                dueDate: 'Due Nov 25',
                onTap: () =>
                    Navigator.pushNamed(context, Routes.memberTaskDetail),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),

        // Recently Completed
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'Recently Completed',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
              Divider(height: 1, color: AppTheme.borderColor),
              Opacity(
                opacity: 0.7,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Integrate Stripe Payment',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            Text(
                              'Done Yesterday',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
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
    );
  }
}

class _TaskRow extends StatelessWidget {
  final String title;
  final String priority;
  final Color priorityColor;
  final Color priorityTextColor;
  final String dueDate;
  final VoidCallback onTap;

  const _TaskRow({
    required this.title,
    required this.priority,
    required this.priorityColor,
    required this.priorityTextColor,
    required this.dueDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.borderLight, width: 2),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: priorityColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          priority,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: priorityTextColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        dueDate,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.backgroundLight,
                foregroundColor: AppTheme.textTertiary,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              child: const Text('Start Work'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SideColumn extends StatelessWidget {
  const _SideColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Team Card
        Container(
          width: double.infinity,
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
                'Team',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 15),
              _TeamMember(
                name: 'Shujaat Khan',
                role: 'Team Lead',
                initials: 'SK',
                color: Colors.blue,
              ),
              const SizedBox(height: 12),
              _TeamMember(
                name: 'Abdul Rehman (You)',
                role: 'Backend Dev',
                initials: 'AR',
                color: Colors.red,
              ),
              const SizedBox(height: 12),
              _TeamMember(
                name: 'Najeeb Khan',
                role: 'Frontend Dev',
                initials: 'NK',
                color: Colors.amber,
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),

        // Repo Health
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.backgroundVeryLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Repository Health',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 15),
              _RepoRow(label: 'Total Commits', value: '142'),
              const SizedBox(height: 10),
              _RepoRow(label: 'Open Issues', value: '12'),
              const SizedBox(height: 10),
              _RepoRow(label: 'Last Sync', value: '2m ago', isBold: false),
            ],
          ),
        ),
      ],
    );
  }
}

class _TeamMember extends StatelessWidget {
  final String name;
  final String role;
  final String initials;
  final Color color;

  const _TeamMember({
    required this.name,
    required this.role,
    required this.initials,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(
            initials,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            Text(
              role,
              style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
            ),
          ],
        ),
      ],
    );
  }
}

class _RepoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _RepoRow({
    required this.label,
    required this.value,
    this.isBold = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}
