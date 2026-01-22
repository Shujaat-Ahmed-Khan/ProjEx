import 'package:flutter/material.dart';
import '../../widgets/team_lead_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Team Lead Projects Screen
/// Shows all projects in a grid with filters
class TeamLeadProjectsScreen extends StatefulWidget {
  const TeamLeadProjectsScreen({super.key});

  @override
  State<TeamLeadProjectsScreen> createState() => _TeamLeadProjectsScreenState();
}

class _TeamLeadProjectsScreenState extends State<TeamLeadProjectsScreen> {
  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return TeamLeadLayout(
      currentRoute: Routes.teamLeadProjects,
      searchPlaceholder: 'Search projects...',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'My Projects',
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, Routes.createProject);
                  },
                  icon: const Icon(Icons.add, size: 20),
                  label: const Text('Create New Project'),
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
            const SizedBox(height: 25),

            // Filters
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: 'All',
                    isActive: _selectedFilter == 'All',
                    onTap: () => setState(() => _selectedFilter = 'All'),
                  ),
                  const SizedBox(width: 15),
                  _FilterChip(
                    label: 'Active',
                    isActive: _selectedFilter == 'Active',
                    onTap: () => setState(() => _selectedFilter = 'Active'),
                  ),
                  const SizedBox(width: 15),
                  _FilterChip(
                    label: 'Completed',
                    isActive: _selectedFilter == 'Completed',
                    onTap: () => setState(() => _selectedFilter = 'Completed'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Projects Grid
            LayoutBuilder(
              builder: (context, constraints) {
                return GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: constraints.maxWidth > 1000
                      ? 3
                      : constraints.maxWidth > 600
                      ? 2
                      : 1,
                  crossAxisSpacing: 25,
                  mainAxisSpacing: 25,
                  childAspectRatio: 1.1,
                  children: [
                    _ProjectCard(
                      icon: '🛒',
                      title: 'E-Commerce App (FYP)',
                      description:
                          'A full-stack e-commerce platform with AI recommendation engine and Flutter mobile app.',
                      status: 'Active',
                      statusColor: AppTheme.successDark,
                      statusBg: AppTheme.successLight,
                      progress: 0.75,
                      dueDate: 'Nov 20, 2025',
                      members: ['AS', 'JD', 'LM', '+2'],
                    ),
                    _ProjectCard(
                      icon: '🤖',
                      title: 'AI Research',
                      description:
                          'Exploratory research into LLM applications for code generation and automated testing.',
                      status: 'Active',
                      statusColor: AppTheme.successDark,
                      statusBg: AppTheme.successLight,
                      progress: 0.10,
                      progressColor: AppTheme.statusSuccess,
                      dueDate: 'Jan 10, 2026',
                      members: ['SK', 'AL'],
                    ),
                    _ProjectCard(
                      icon: '📱',
                      title: 'Old Mobile App',
                      description:
                          'Legacy mobile application for customer loyalty rewards. Archived for reference.',
                      status: 'Completed',
                      statusColor: AppTheme.accentPurpleDark,
                      statusBg: AppTheme.accentPurpleLight,
                      progress: 1.0,
                      progressColor: AppTheme.accentPurpleDarker,
                      dueDate: 'Done Oct 01',
                      members: ['AS', 'SK'],
                      isCompleted: true,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Filter Chip Widget
class _FilterChip extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.infoLight : Colors.white,
          border: Border.all(
            color: isActive ? AppTheme.primaryBlue : AppTheme.borderColor,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isActive ? AppTheme.primaryBlue : AppTheme.textSecondary,
            fontFamily: 'Inter',
          ),
        ),
      ),
    );
  }
}

// Project Card Widget
class _ProjectCard extends StatefulWidget {
  final String icon;
  final String title;
  final String description;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final double progress;
  final Color progressColor;
  final String dueDate;
  final List<String> members;
  final bool isCompleted;

  const _ProjectCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.status,
    required this.statusColor,
    required this.statusBg,
    required this.progress,
    this.progressColor = AppTheme.primaryBlue,
    required this.dueDate,
    required this.members,
    this.isCompleted = false,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(context, Routes.runningProjectDetails),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()
            ..translate(0.0, _isHovered ? -4.0 : 0.0),
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderColor),
              boxShadow: _isHovered
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ]
                  : [],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon and Status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.backgroundLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          widget.icon,
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: widget.statusBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        widget.status,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: widget.statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Title
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                    fontFamily: 'Inter',
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // Description
                Expanded(
                  child: Text(
                    widget.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                      fontFamily: 'Inter',
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 20),

                // Progress Bar
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Progress',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.textTertiary,
                          ),
                        ),
                        Text(
                          '${(widget.progress * 100).toInt()}%',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.textTertiary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppTheme.backgroundLight,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: widget.progress,
                        child: Container(
                          decoration: BoxDecoration(
                            color: widget.progressColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: AppTheme.textSecondary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          widget.dueDate,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        for (var member in widget.members.take(4))
                          Align(
                            widthFactor: 0.7,
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: member.startsWith('+')
                                    ? AppTheme.borderLight
                                    : AppTheme.primaryBlue,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  member,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
