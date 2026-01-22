/// Route names for navigation throughout the app
class Routes {
  // Authentication Routes
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String roleSelection = '/role-selection';

  // Team Member Routes
  static const String memberDashboard = '/member/dashboard';
  static const String myTaskList = '/member/tasks';
  static const String memberProjectDashboard = '/member/project';
  static const String memberTaskDetail = '/member/task-detail';

  // Team Lead Routes
  static const String teamLeadDashboard = '/lead/dashboard';
  static const String teamLeadProjects = '/lead/projects';
  static const String projectTeamGrid = '/lead/project-team-grid';
  static const String runningProjectDetails = '/lead/project-details';
  static const String createProject = '/lead/create-project';
  static const String editProjectDetails = '/lead/edit-project';
  static const String addTeam = '/lead/add-team';
  static const String manageTeam = '/lead/manage-team';
  static const String addMemberAndTask = '/lead/add-member-task';
  static const String manageTask = '/lead/manage-task';
  static const String editTask = '/lead/edit-task';
  static const String memberDetail = '/lead/member-detail';
  static const String memberCommit = '/lead/member-commit';
  static const String githubDetail = '/lead/github-detail';

  // Supervisor Routes
  static const String supervisorDashboard = '/supervisor/dashboard';
  static const String supervisorAnalytics = '/supervisor/analytics';
  static const String supervisorProjectOverview =
      '/supervisor/project-overview';
}
