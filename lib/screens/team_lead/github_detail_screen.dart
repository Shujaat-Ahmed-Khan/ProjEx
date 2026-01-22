import 'package:flutter/material.dart';
import '../../widgets/team_lead_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Repository Stats Model
class RepoStats {
  final int commits;
  final int contributors;
  final int branches;
  final int pullRequests;
  final int issues;
  final String lastCommit;

  const RepoStats({
    required this.commits,
    required this.contributors,
    required this.branches,
    required this.pullRequests,
    required this.issues,
    required this.lastCommit,
  });
}

/// Contributor Model
class Contributor {
  final String name;
  final String avatar;
  final int commits;
  final int additions;
  final int deletions;

  const Contributor({
    required this.name,
    required this.avatar,
    required this.commits,
    required this.additions,
    required this.deletions,
  });
}

/// GitHub Detail Screen - Repository overview with stats and team members
///
/// Features:
/// - Repository header with stats
/// - Contributor list with commit stats
/// - Recent activity
/// - Navigation to member commit details
class GitHubDetailScreen extends StatelessWidget {
  const GitHubDetailScreen({super.key});

  final RepoStats _repoStats = const RepoStats(
    commits: 247,
    contributors: 6,
    branches: 3,
    pullRequests: 12,
    issues: 8,
    lastCommit: '2 hours ago',
  );

  final List<Contributor> _contributors = const [
    Contributor(
      name: 'Abdul Rahman',
      avatar: 'AR',
      commits: 47,
      additions: 1247,
      deletions: 234,
    ),
    Contributor(
      name: 'Sarah Johnson',
      avatar: 'SJ',
      commits: 23,
      additions: 892,
      deletions: 156,
    ),
    Contributor(
      name: 'Michael Chen',
      avatar: 'MC',
      commits: 31,
      additions: 1156,
      deletions: 278,
    ),
    Contributor(
      name: 'Emma Davis',
      avatar: 'ED',
      commits: 18,
      additions: 634,
      deletions: 89,
    ),
    Contributor(
      name: 'David Wilson',
      avatar: 'DW',
      commits: 27,
      additions: 945,
      deletions: 167,
    ),
    Contributor(
      name: 'Lisa Brown',
      avatar: 'LB',
      commits: 35,
      additions: 1089,
      deletions: 312,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return TeamLeadLayout(
      currentRoute: Routes.githubDetail,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumb
            Row(
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Projects',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: AppTheme.textSecondary,
                ),
                Text(
                  'E-Commerce App',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Repository Header
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: AppTheme.cardBackground,
                borderRadius: BorderRadius.circular(AppTheme.radiusL),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Repo Title and Description
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppTheme.textVeryDark,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.code,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'E-Commerce App',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'A modern e-commerce application built with Flutter and Firebase',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // GitHub Link
                      IconButton(
                        onPressed: () {
                          // Open GitHub URL
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Opening GitHub repository...'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.open_in_new),
                        tooltip: 'Open in GitHub',
                        style: IconButton.styleFrom(
                          backgroundColor: AppTheme.backgroundColor,
                          foregroundColor: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Stats Grid
                  Row(
                    children: [
                      _buildStatItem(
                        'Commits',
                        _repoStats.commits.toString(),
                        Icons.commit,
                      ),
                      _buildStatItem(
                        'Contributors',
                        _repoStats.contributors.toString(),
                        Icons.people,
                      ),
                      _buildStatItem(
                        'Branches',
                        _repoStats.branches.toString(),
                        Icons.call_split,
                      ),
                      _buildStatItem(
                        'PRs',
                        _repoStats.pullRequests.toString(),
                        Icons.merge_type,
                      ),
                      _buildStatItem(
                        'Issues',
                        _repoStats.issues.toString(),
                        Icons.bug_report,
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppTheme.backgroundColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Last Commit',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textSecondary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _repoStats.lastCommit,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppTheme.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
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
            const SizedBox(height: 30),

            // Contributors Section
            Text(
              'Contributors',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            // Contributors List
            Container(
              decoration: BoxDecoration(
                color: AppTheme.cardBackground,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _contributors.length,
                separatorBuilder: (context, index) =>
                    Divider(color: AppTheme.borderColor, height: 1),
                itemBuilder: (context, index) {
                  final contributor = _contributors[index];
                  return InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, Routes.memberCommit);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Avatar
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: _getAvatarColor(contributor.avatar),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: Text(
                                contributor.avatar,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Name
                          Expanded(
                            child: Text(
                              contributor.name,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ),

                          // Stats
                          Row(
                            children: [
                              _buildContributorStat(
                                '${contributor.commits}',
                                'commits',
                              ),
                              const SizedBox(width: 16),
                              _buildContributorStat(
                                '+${contributor.additions}',
                                'additions',
                                color: AppTheme.statusSuccess,
                              ),
                              const SizedBox(width: 16),
                              _buildContributorStat(
                                '-${contributor.deletions}',
                                'deletions',
                                color: AppTheme.statusError,
                              ),
                            ],
                          ),

                          // Arrow
                          Icon(
                            Icons.chevron_right,
                            color: AppTheme.textSecondary,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),

            // Recent Activity Section
            Text(
              'Recent Activity',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            // Activity Items
            Container(
              decoration: BoxDecoration(
                color: AppTheme.cardBackground,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: Column(
                children: [
                  _buildActivityItem(
                    'Abdul Rahman',
                    'pushed 3 commits to main',
                    '2 hours ago',
                    avatar: 'AR',
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildActivityItem(
                    'Sarah Johnson',
                    'opened pull request #12',
                    '4 hours ago',
                    avatar: 'SJ',
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildActivityItem(
                    'Michael Chen',
                    'merged pull request #11',
                    '6 hours ago',
                    avatar: 'MC',
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildActivityItem(
                    'Emma Davis',
                    'commented on issue #8',
                    '1 day ago',
                    avatar: 'ED',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppTheme.primaryBlue, size: 20),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContributorStat(String value, String label, {Color? color}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color ?? AppTheme.textPrimary,
            fontFamily: 'monospace',
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 10, color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  Widget _buildActivityItem(
    String user,
    String action,
    String time, {
    required String avatar,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: _getAvatarColor(avatar),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                avatar,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Activity
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: user,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  TextSpan(
                    text: ' $action',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Time
          Text(
            time,
            style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  Color _getAvatarColor(String initials) {
    final colors = [
      AppTheme.statusError, // Red
      AppTheme.statusWarning, // Yellow
      AppTheme.statusSuccess, // Green
      AppTheme.statusInfo, // Blue
      AppTheme.accentPurple, // Purple
      AppTheme.accentOrange, // Orange
    ];
    return colors[initials.hashCode % colors.length];
  }
}
