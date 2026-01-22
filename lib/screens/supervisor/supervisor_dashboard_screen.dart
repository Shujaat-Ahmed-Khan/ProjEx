import 'package:flutter/material.dart';
import '../../widgets/supervisor_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Supervisor Dashboard Screen
///
/// Features:
/// - Projects grid with clickable project cards
/// - Project selection state management
/// - Consistent layout with sidebar and top bar
class SupervisorDashboardScreen extends StatefulWidget {
  const SupervisorDashboardScreen({super.key});

  @override
  State<SupervisorDashboardScreen> createState() =>
      _SupervisorDashboardScreenState();
}

class _SupervisorDashboardScreenState extends State<SupervisorDashboardScreen> {
  int? _selectedProjectIndex;

  @override
  Widget build(BuildContext context) {
    return SupervisorLayout(
      currentRoute: Routes.supervisorDashboard,
      hasSelectedProject: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page Title
            const Text(
              'My Dashboard',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 30),

            // Projects Section
            _buildProjectsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Projects',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 20),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1.2,
          ),
          itemCount: 6,
          itemBuilder: (context, index) {
            return _buildProjectCard(index);
          },
        ),
      ],
    );
  }

  Widget _buildProjectCard(int index) {
    final projects = [
      {
        'name': 'E-Commerce Platform',
        'team': 'Team Alpha',
        'progress': 75,
        'status': 'On Track',
        'statusColor': AppTheme.statusSuccess,
      },
      {
        'name': 'Mobile Banking App',
        'team': 'Team Beta',
        'progress': 60,
        'status': 'At Risk',
        'statusColor': AppTheme.statusWarning,
      },
      {
        'name': 'IoT Dashboard',
        'team': 'Team Gamma',
        'progress': 90,
        'status': 'Excellent',
        'statusColor': AppTheme.statusSuccess,
      },
      {
        'name': 'AI Chatbot',
        'team': 'Team Delta',
        'progress': 45,
        'status': 'Behind',
        'statusColor': AppTheme.statusError,
      },
      {
        'name': 'Data Analytics Tool',
        'team': 'Team Epsilon',
        'progress': 80,
        'status': 'On Track',
        'statusColor': AppTheme.statusSuccess,
      },
      {
        'name': 'Learning Management',
        'team': 'Team Zeta',
        'progress': 55,
        'status': 'At Risk',
        'statusColor': AppTheme.statusWarning,
      },
    ];

    final project = projects[index];
    final isSelected = _selectedProjectIndex == index;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedProjectIndex = index;
          });
          // Navigate to analytics screen when project is selected
          Navigator.pushReplacementNamed(context, Routes.supervisorAnalytics);
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.primaryBlue.withOpacity(0.1)
                : AppTheme.cardBackground,
            borderRadius: BorderRadius.circular(AppTheme.radiusL),
            border: isSelected
                ? Border.all(color: AppTheme.primaryBlueDark, width: 2)
                : null,
            boxShadow: AppTheme.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Project Name
              Text(
                project['name'] as String,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 8),

              // Team Name
              Text(
                project['team'] as String,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 15),

              // Progress Bar
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Progress',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      Text(
                        '${project['progress']}%',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (project['progress'] as int) / 100,
                    backgroundColor: AppTheme.borderColor,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      project['statusColor'] as Color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              // Status
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (project['statusColor'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  project['status'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: project['statusColor'] as Color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
