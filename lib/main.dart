import 'package:flutter/material.dart';
import 'package:projex/screens/login_screen.dart';
import 'package:projex/screens/signup_screen.dart';
import 'package:projex/screens/forgot_password_screen.dart';
import 'package:projex/screens/role_selection_screen.dart';
import 'package:projex/screens/team_lead/team_lead_dashboard_screen.dart';
import 'package:projex/screens/team_lead/team_lead_projects_screen.dart';
import 'package:projex/screens/team_lead/create_project_screen.dart';
import 'package:projex/screens/team_lead/edit_project_screen.dart';
import 'package:projex/screens/team_lead/project_details_screen.dart';
import 'package:projex/screens/team_lead/project_team_grid_screen.dart';
import 'package:projex/screens/team_lead/add_team_screen.dart';
import 'package:projex/screens/team_lead/manage_team_screen.dart';
import 'package:projex/screens/team_lead/member_detail_screen.dart';
import 'package:projex/screens/team_lead/add_member_task_screen.dart';
import 'package:projex/screens/team_lead/manage_task_screen.dart';
import 'package:projex/screens/team_lead/edit_task_screen.dart';
import 'package:projex/screens/team_lead/github_detail_screen.dart';
import 'package:projex/screens/team_lead/member_commit_screen.dart';
import 'package:projex/screens/team_member/member_dashboard_screen.dart';
import 'package:projex/screens/team_member/member_project_dashboard_screen.dart';
import 'package:projex/screens/team_member/my_task_list_screen.dart';
import 'package:projex/screens/team_member/member_task_detail_screen.dart';
import 'package:projex/screens/supervisor/supervisor_dashboard_screen.dart';
import 'package:projex/screens/supervisor/supervisor_analytics_screen.dart';
import 'package:projex/screens/supervisor/supervisor_project_overview_screen.dart';
import 'package:projex/theme/app_theme.dart';
import 'package:projex/navigation/routes.dart';

void main() {
  runApp(const ProjExApp());
}

class ProjExApp extends StatelessWidget {
  const ProjExApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ProjEx - Project Management',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      // Initial route
      initialRoute: Routes.login,

      // Route configuration
      routes: {
        // Authentication Routes
        Routes.login: (context) => const LoginScreen(),
        Routes.signup: (context) => const SignupScreen(),
        Routes.forgotPassword: (context) => const ForgotPasswordScreen(),
        Routes.roleSelection: (context) => const RoleSelectionScreen(),

        // Team Lead Routes
        Routes.teamLeadDashboard: (context) => const TeamLeadDashboardScreen(),
        Routes.teamLeadProjects: (context) => const TeamLeadProjectsScreen(),
        Routes.createProject: (context) => const CreateProjectScreen(),
        Routes.editProjectDetails: (context) => const EditProjectScreen(),
        Routes.runningProjectDetails: (context) => const ProjectDetailsScreen(),
        Routes.projectTeamGrid: (context) => const ProjectTeamGridScreen(),
        Routes.addTeam: (context) => const AddTeamScreen(),
        Routes.manageTeam: (context) => const ManageTeamScreen(),
        Routes.memberDetail: (context) => const MemberDetailScreen(),
        Routes.addMemberAndTask: (context) => const SetupTasksScreen(),
        Routes.manageTask: (context) => const ManageTaskScreen(),
        Routes.editTask: (context) => const EditTaskScreen(),
        Routes.githubDetail: (context) => const GitHubDetailScreen(),
        Routes.memberCommit: (context) => const MemberCommitScreen(),

        // Team Member Routes
        Routes.memberDashboard: (context) => const MemberDashboardScreen(),
        Routes.memberProjectDashboard: (context) =>
            const MemberProjectDashboardScreen(),
        Routes.myTaskList: (context) => const MyTaskListScreen(),
        Routes.memberTaskDetail: (context) => const MemberTaskDetailScreen(),

        // Supervisor Routes
        Routes.supervisorDashboard: (context) =>
            const SupervisorDashboardScreen(),
        Routes.supervisorAnalytics: (context) =>
            const SupervisorAnalyticsScreen(),
        Routes.supervisorProjectOverview: (context) =>
            const SupervisorProjectOverviewScreen(),
      },

      // Fallback for undefined routes
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (context) => const LoginScreen());
      },
    );
  }
}
