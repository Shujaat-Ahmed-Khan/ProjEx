import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../navigation/routes.dart';

/// Supervisor Layout Widget - Provides consistent sidebar and top bar for supervisor screens
///
/// Features:
/// - Sidebar with navigation menu (conditional based on project selection)
/// - Top bar with breadcrumbs and user profile dropdown
/// - Responsive design
/// - Active route highlighting
class SupervisorLayout extends StatelessWidget {
  final String currentRoute;
  final Widget child;
  final bool hasSelectedProject;

  const SupervisorLayout({
    super.key,
    required this.currentRoute,
    required this.child,
    this.hasSelectedProject = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Row(
        children: [
          // Sidebar
          if (isDesktop) _buildSidebar(context),

          // Main Content
          Expanded(
            child: Column(
              children: [
                // Top Bar
                _buildTopBar(context),

                // Page Content
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),

      // Mobile Drawer
      drawer: !isDesktop ? _buildSidebar(context) : null,
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 260,
      color: Colors.white,
      child: Column(
        children: [
          // Brand
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryBlueDark,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.business_center,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'ProjEx',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryBlueDark,
                  ),
                ),
              ],
            ),
          ),

          // Navigation Links
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _buildNavItem(
                  context,
                  icon: Icons.dashboard,
                  label: hasSelectedProject
                      ? 'Back to Dashboard'
                      : 'My Dashboard',
                  route: Routes.supervisorDashboard,
                  isActive: currentRoute == Routes.supervisorDashboard,
                ),
                if (hasSelectedProject) ...[
                  _buildNavItem(
                    context,
                    icon: Icons.analytics,
                    label: 'Analytics',
                    route: Routes.supervisorAnalytics,
                    isActive: currentRoute == Routes.supervisorAnalytics,
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.insights,
                    label: 'Project Overview',
                    route: Routes.supervisorProjectOverview,
                    isActive: currentRoute == Routes.supervisorProjectOverview,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
    required bool isActive,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        color: isActive
            ? AppTheme.primaryBlue.withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: () => Navigator.pushReplacementNamed(context, route),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: isActive
                      ? AppTheme.primaryBlue
                      : AppTheme.textSecondary,
                ),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isActive
                        ? AppTheme.primaryBlue
                        : AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Search Bar
          Container(
            width: 300,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.backgroundColor,
              borderRadius: BorderRadius.circular(AppTheme.radiusS),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Icon(
                    Icons.search,
                    size: 18,
                    color: AppTheme.iconColor,
                  ),
                ),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Search student projects...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: AppTheme.iconColor,
                        fontSize: 14,
                      ),
                    ),
                    style: const TextStyle(
                      color: AppTheme.textTertiary,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // User Profile Dropdown
          PopupMenuButton<String>(
            offset: const Offset(0, 50),
            tooltip: 'Profile Options',
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onSelected: (value) {
              if (value == 'switch_role') {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.roleSelection,
                  (route) => false,
                );
              } else if (value == 'logout') {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.login,
                  (route) => false,
                );
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'switch_role',
                child: Row(
                  children: const [
                    Icon(
                      Icons.swap_horiz,
                      size: 20,
                      color: AppTheme.textSecondary,
                    ),
                    SizedBox(width: 12),
                    Text('Switch Role', style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: const [
                    Icon(Icons.logout, size: 20, color: Colors.red),
                    SizedBox(width: 12),
                    Text(
                      'Logout',
                      style: TextStyle(fontSize: 14, color: Colors.red),
                    ),
                  ],
                ),
              ),
            ],
            child: Row(
              children: [
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Dr. Ayesha Khan',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      'Supervisor',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 15),
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryBlueDark,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      'AK',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.keyboard_arrow_down,
                  size: 20,
                  color: AppTheme.textSecondary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
