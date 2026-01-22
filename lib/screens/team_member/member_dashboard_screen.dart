import 'package:flutter/material.dart';
import '../../widgets/team_member_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Member Dashboard Screen
/// Matches dashboard.html
class MemberDashboardScreen extends StatelessWidget {
  const MemberDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TeamMemberLayout(
      currentRoute: Routes.memberDashboard,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            const _WelcomeSection(),
            const SizedBox(height: 30),

            // Projects Grid
            LayoutBuilder(
              builder: (context, constraints) {
                // Responsive Grid
                final isWide = constraints.maxWidth > 700;
                return GridView.count(
                  crossAxisCount: isWide ? 2 : 1,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 25,
                  mainAxisSpacing: 25,
                  childAspectRatio: 1.5, // Adjust aspect ratio as needed
                  children: [
                    _ProjectCard(
                      title: 'E-Commerce App (FYP)',
                      role: 'Backend Dev',
                      description:
                          'Full-stack e-commerce platform. Your focus is API integration and Auth.',
                      icon: '🛒',
                      pendingTasks: 3,
                      dueToday: 1,
                      updatedTime: 'Updated 2h ago',
                      onTap: () => Navigator.pushNamed(
                        context,
                        Routes.memberProjectDashboard,
                      ),
                    ),
                    _ProjectCard(
                      title: 'AI Research',
                      role: 'Researcher',
                      description:
                          'Exploratory research into LLM applications. Your focus is data collection.',
                      icon: '🤖',
                      pendingTasks: 1,
                      dueToday: 0,
                      updatedTime: 'Updated yesterday',
                      onTap: () {
                        // Placeholder for other projects
                        // For demo, we can just go to the same dashboard or show a snackbar
                        Navigator.pushNamed(
                          context,
                          Routes.memberProjectDashboard,
                        );
                      },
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

class _WelcomeSection extends StatelessWidget {
  const _WelcomeSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome, Abdul!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        const SizedBox(height: 5),
        Text(
          'Select a project to view your assigned tasks and updates.',
          style: TextStyle(
            fontSize: 16,
            color: AppTheme.textSecondary,
            fontFamily: 'Inter',
          ),
        ),
      ],
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final String title;
  final String role;
  final String description;
  final String icon;
  final int pendingTasks;
  final int dueToday;
  final String updatedTime;
  final VoidCallback onTap;

  const _ProjectCard({
    required this.title,
    required this.role,
    required this.description,
    required this.icon,
    required this.pendingTasks,
    required this.dueToday,
    required this.updatedTime,
    required this.onTap,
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
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()
            ..translate(0.0, _isHovered ? -4.0 : 0.0),
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isHovered ? AppTheme.primaryBlue : AppTheme.borderColor,
            ),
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
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.infoLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      widget.icon,
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.backgroundVeryLight,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.borderColor),
                    ),
                    child: Text(
                      widget.role,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              // Title & Desc
              Text(
                widget.title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  widget.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 20),

              // Stats
              Row(
                children: [
                  _StatItem(value: '${widget.pendingTasks}', label: 'Pending'),
                  const SizedBox(width: 20),
                  _StatItem(value: '${widget.dueToday}', label: 'Due Today'),
                ],
              ),
              const SizedBox(height: 20),

              // Footer
              Container(
                padding: const EdgeInsets.only(top: 15),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AppTheme.backgroundLight),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.updatedTime,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const Text(
                      'Open Project →',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppTheme.chartMuted),
        ),
      ],
    );
  }
}
