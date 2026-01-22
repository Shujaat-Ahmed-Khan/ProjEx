import 'package:flutter/material.dart';
import '../../widgets/team_member_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// My Task List Screen
/// Matches my task list.html
class MyTaskListScreen extends StatefulWidget {
  const MyTaskListScreen({super.key});

  @override
  State<MyTaskListScreen> createState() => _MyTaskListScreenState();
}

class _MyTaskListScreenState extends State<MyTaskListScreen> {
  String _selectedFilter = 'All Active';
  final List<String> _filters = [
    'All Active',
    'Ready to Start',
    'Blocked',
    'Completed',
  ];

  @override
  Widget build(BuildContext context) {
    return TeamMemberLayout(
      currentRoute: Routes.myTaskList,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            // Page Header
            _buildPageHeader(),
            const SizedBox(height: 25),

            // Filters
            _buildFilters(),
            const SizedBox(height: 20),

            // Task List
            _buildTaskList(),
          ],
        ),
      ),
    );
  }

  Widget _buildPageHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Task List',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'Ordered by priority and dependency constraints.',
              style: TextStyle(fontSize: 15, color: AppTheme.textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilters() {
    return Row(
      children: _filters.map((filter) {
        final isActive = _selectedFilter == filter;
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: InkWell(
            onTap: () => setState(() => _selectedFilter = filter),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isActive ? AppTheme.infoLight : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isActive ? AppTheme.primaryBlue : AppTheme.borderColor,
                ),
              ),
              child: Text(
                filter,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isActive
                      ? AppTheme.primaryBlue
                      : AppTheme.textSecondary,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTaskList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Do First (High Priority)'),
        _TaskCard(
          title: 'Fix Login Session Timeout Bug',
          taskId: 'T13',
          status: 'In Progress',
          project: 'E-Commerce App',
          dueDate: 'Due Tomorrow',
          isUrgent: true,
          priorityColor: Colors.red,
          midContent: const Text(
            '✓ No Blockers',
            style: TextStyle(
              color: AppTheme.successAlt,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          onTap: () => Navigator.pushNamed(context, Routes.memberTaskDetail),
        ),
        const SizedBox(height: 15),
        _TaskCard(
          title: 'Setup Database Schema',
          taskId: 'T15',
          status: 'Pending',
          project: 'E-Commerce App',
          dueDate: 'Due Nov 18',
          isUrgent: false,
          priorityColor: Colors.red,
          midContent: const Text(
            '✓ No Blockers',
            style: TextStyle(
              color: AppTheme.successAlt,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          onTap: () => Navigator.pushNamed(context, Routes.memberTaskDetail),
        ),

        const SizedBox(height: 30),
        _buildSectionTitle('Upcoming / Blocked'),

        Opacity(
          opacity: 0.7,
          child: _TaskCard(
            title: 'Review Payment Gateway Integration',
            taskId: 'T22',
            status: 'Waiting',
            project: 'E-Commerce App',
            dueDate: 'Due Nov 22',
            isUrgent: false,
            priorityColor: Colors.orange,
            backgroundColor: AppTheme.backgroundAlt,
            midContent: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.errorLight,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.block, size: 12, color: AppTheme.errorDark),
                  SizedBox(width: 4),
                  Text(
                    'Blocked by #T12',
                    style: TextStyle(
                      color: AppTheme.errorDark,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            onTap: () {},
          ),
        ),
        const SizedBox(height: 15),
        _TaskCard(
          title: 'Update API Documentation',
          taskId: 'T18',
          status: 'Pending',
          project: 'Internal Dash',
          dueDate: 'Due Nov 25',
          isUrgent: false,
          priorityColor: Colors.green,
          midContent: const Text(
            'Low Priority',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
          ),
          onTap: () => Navigator.pushNamed(context, Routes.memberTaskDetail),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppTheme.chartMuted,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _TaskCard extends StatefulWidget {
  final String title;
  final String taskId;
  final String status;
  final String project;
  final String dueDate;
  final bool isUrgent;
  final Color priorityColor;
  final Widget midContent;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _TaskCard({
    required this.title,
    required this.taskId,
    required this.status,
    required this.project,
    required this.dueDate,
    required this.isUrgent,
    required this.priorityColor,
    required this.midContent,
    this.backgroundColor = Colors.white,
    required this.onTap,
  });

  @override
  State<_TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<_TaskCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()
            ..translate(0.0, _isHovered ? -2.0 : 0.0),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered ? AppTheme.borderLight : AppTheme.borderColor,
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 700;
              if (isWide) {
                return Row(
                  children: [
                    Expanded(flex: 3, child: _buildLeftContent()),
                    Expanded(flex: 2, child: widget.midContent),
                    Expanded(flex: 2, child: _buildRightContent()),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLeftContent(),
                    const SizedBox(height: 15),
                    widget.midContent,
                    const SizedBox(height: 15),
                    _buildRightContent(alignRight: false),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLeftContent() {
    return Row(
      children: [
        Container(
          width: 4,
          height: 40,
          decoration: BoxDecoration(
            color: widget.priorityColor,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: TextStyle(
                  fontSize: 16,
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
                      color: AppTheme.backgroundLight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '#${widget.taskId}',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: AppTheme.textTertiary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    widget.status,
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
      ],
    );
  }

  Widget _buildRightContent({bool alignRight = true}) {
    return Column(
      crossAxisAlignment: alignRight
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppTheme.infoLight,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            widget.project,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.primaryBlue,
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          widget.dueDate,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: widget.isUrgent
                ? AppTheme.statusError
                : AppTheme.textTertiary,
          ),
        ),
      ],
    );
  }
}
