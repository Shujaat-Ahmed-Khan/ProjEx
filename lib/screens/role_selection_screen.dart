import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../navigation/routes.dart';

/// Role Selection Screen - Converted from Role selection.html
///
/// Features:
/// - Three role cards: Team Lead, Team Member, Supervisor
/// - Radio button selection with visual feedback
/// - Selected state styling (blue border, light blue background)
/// - Hover effects on cards
/// - Navigation based on selected role
class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

enum UserRole { teamLead, teamMember, supervisor }

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  UserRole _selectedRole = UserRole.teamLead;

  void _handleContinue() {
    // Navigate based on selected role
    switch (_selectedRole) {
      case UserRole.teamLead:
        Navigator.pushReplacementNamed(context, Routes.teamLeadDashboard);
        break;
      case UserRole.teamMember:
        Navigator.pushReplacementNamed(context, Routes.memberDashboard);
        break;
      case UserRole.supervisor:
        Navigator.pushReplacementNamed(context, Routes.supervisorDashboard);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Center(
        child: Container(
          width: isDesktop ? 1000 : size.width * 0.9,
          height: isDesktop ? 650 : null,
          constraints: BoxConstraints(maxHeight: isDesktop ? 650 : size.height),
          decoration: BoxDecoration(
            color: AppTheme.cardBackground,
            borderRadius: BorderRadius.circular(AppTheme.radiusXL),
            boxShadow: AppTheme.cardShadow,
          ),
          child: isDesktop
              ? Row(
                  children: [
                    Expanded(flex: 4, child: _buildBrandSection()),
                    Expanded(flex: 6, child: _buildContentSection()),
                  ],
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [_buildBrandSection(), _buildContentSection()],
                  ),
                ),
        ),
      ),
    );
  }

  /// Brand section with gradient background and decorative elements
  Widget _buildBrandSection() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing2XL),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.primaryBlue, AppTheme.primaryBlueDark],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusXL),
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            right: 50,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Brand content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.layers, color: Colors.white, size: 40),
                    const SizedBox(width: 15),
                    const Text(
                      'ProjEx',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Choose your workspace\ncontext to proceed.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white.withOpacity(0.9),
                    fontFamily: 'Inter',
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Content section with role selection cards
  Widget _buildContentSection() {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacing3XL),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          const Text(
            'Who are you today?',
            style: TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
              fontFamily: 'Inter',
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Select your role to access the appropriate dashboard.',
            style: TextStyle(
              fontSize: 15,
              color: AppTheme.textSecondary,
              fontFamily: 'Inter',
            ),
          ),
          const SizedBox(height: 30),

          // Role Cards
          _buildRoleCard(
            role: UserRole.teamLead,
            icon: Icons.work_outline,
            title: 'Team Lead',
            description: 'Create projects, assign tasks, and manage the team.',
          ),
          const SizedBox(height: 15),
          _buildRoleCard(
            role: UserRole.teamMember,
            icon: Icons.code,
            title: 'Team Member',
            description: 'View tasks and update status.',
          ),
          const SizedBox(height: 15),
          _buildRoleCard(
            role: UserRole.supervisor,
            icon: Icons.visibility_outlined,
            title: 'Supervisor',
            description: 'Monitor progress, view reports, and analyze health.',
          ),
          const SizedBox(height: 30),

          // Continue Button
          SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: _handleContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusM),
                ),
                elevation: 0,
                shadowColor: AppTheme.primaryBlue.withOpacity(0.2),
              ),
              child: const Text(
                'Continue to Dashboard',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Individual role card with radio selection
  Widget _buildRoleCard({
    required UserRole role,
    required IconData icon,
    required String title,
    required String description,
  }) {
    final isSelected = _selectedRole == role;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedRole = role;
        });
      },
      borderRadius: BorderRadius.circular(AppTheme.radiusL),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppTheme.primaryBlue : AppTheme.borderColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(AppTheme.radiusL),
          color: isSelected ? const Color(0xFFEFF6FF) : AppTheme.cardBackground,
        ),
        child: Row(
          children: [
            // Icon Container
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.infoAlt : AppTheme.borderColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusM),
              ),
              child: Icon(
                icon,
                color: isSelected
                    ? AppTheme.primaryBlue
                    : AppTheme.textSecondary,
                size: 28,
              ),
            ),
            const SizedBox(width: 20),

            // Role Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
            ),

            // Radio indicator (visual only, entire card is clickable)
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppTheme.primaryBlue
                      : AppTheme.borderColor,
                  width: 2,
                ),
                color: isSelected ? AppTheme.primaryBlue : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(Icons.circle, size: 10, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
