import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../widgets/supervisor_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Supervisor Project Overview Screen
///
/// Features:
/// - Breadcrumb navigation
/// - Project burndown chart
/// - Member performance metrics
/// - AI insights section
class SupervisorProjectOverviewScreen extends StatefulWidget {
  const SupervisorProjectOverviewScreen({super.key});

  @override
  State<SupervisorProjectOverviewScreen> createState() =>
      _SupervisorProjectOverviewScreenState();
}

class _SupervisorProjectOverviewScreenState
    extends State<SupervisorProjectOverviewScreen> {
  @override
  Widget build(BuildContext context) {
    return SupervisorLayout(
      currentRoute: Routes.supervisorProjectOverview,
      hasSelectedProject: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumb Navigation
            _buildBreadcrumb(),

            const SizedBox(height: 20),

            // Page Title
            const Text(
              'Project Overview',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),

            const SizedBox(height: 30),

            // Main Content Grid
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column - Burndown Chart
                Expanded(flex: 2, child: _buildBurndownChart()),

                const SizedBox(width: 30),

                // Right Column - Member Performance and AI Insights
                Expanded(
                  child: Column(
                    children: [
                      _buildMemberPerformance(),
                      const SizedBox(height: 30),
                      _buildAiInsights(),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBreadcrumb() {
    return Row(
      children: [
        TextButton(
          onPressed: () => Navigator.pushReplacementNamed(
            context,
            Routes.supervisorDashboard,
          ),
          child: const Text(
            'Home',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '>',
            style: TextStyle(color: AppTheme.iconColor, fontSize: 14),
          ),
        ),
        const Text(
          'Project Overview',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildBurndownChart() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(AppTheme.radiusL),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Project Burndown Chart',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 400,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  horizontalInterval: 20,
                  verticalInterval: 1,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(color: AppTheme.borderColor, strokeWidth: 1);
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(color: AppTheme.borderColor, strokeWidth: 1);
                  },
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        const days = [
                          'Day 1',
                          'Day 5',
                          'Day 10',
                          'Day 15',
                          'Day 20',
                          'Day 25',
                          'Day 30',
                        ];
                        if (value.toInt() < days.length) {
                          return Text(
                            days[value.toInt()],
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 20,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 12,
                          ),
                        );
                      },
                      reservedSize: 40,
                    ),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: AppTheme.borderColor),
                ),
                minX: 0,
                maxX: 6,
                minY: 0,
                maxY: 100,
                lineBarsData: [
                  // Ideal burndown line
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 100),
                      FlSpot(1, 85),
                      FlSpot(2, 70),
                      FlSpot(3, 55),
                      FlSpot(4, 40),
                      FlSpot(5, 25),
                      FlSpot(6, 10),
                    ],
                    isCurved: false,
                    color: AppTheme.chartMuted,
                    barWidth: 2,
                    dotData: FlDotData(show: false),
                  ),
                  // Actual burndown line
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 100),
                      FlSpot(1, 88),
                      FlSpot(2, 75),
                      FlSpot(3, 60),
                      FlSpot(4, 45),
                      FlSpot(5, 35),
                      FlSpot(6, 25),
                    ],
                    isCurved: true,
                    color: AppTheme.primaryBlue,
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) =>
                          FlDotCirclePainter(
                            radius: 4,
                            color: AppTheme.primaryBlue,
                            strokeWidth: 2,
                            strokeColor: Colors.white,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(width: 12, height: 2, color: AppTheme.chartMuted),
                  const SizedBox(width: 8),
                  const Text(
                    'Ideal',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Row(
                children: [
                  Container(width: 12, height: 2, color: AppTheme.primaryBlue),
                  const SizedBox(width: 8),
                  const Text(
                    'Actual',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMemberPerformance() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Member Performance',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          _buildMemberItem('Alice Johnson', 95, 'Excellent'),
          const SizedBox(height: 15),
          _buildMemberItem('Bob Smith', 87, 'Good'),
          const SizedBox(height: 15),
          _buildMemberItem('Carol Davis', 92, 'Excellent'),
          const SizedBox(height: 15),
          _buildMemberItem('David Wilson', 78, 'Good'),
          const SizedBox(height: 15),
          _buildMemberItem('Eva Brown', 85, 'Good'),
        ],
      ),
    );
  }

  Widget _buildMemberItem(String name, int score, String status) {
    Color statusColor;
    switch (status) {
      case 'Excellent':
        statusColor = AppTheme.statusSuccess;
        break;
      case 'Good':
        statusColor = AppTheme.statusInfo;
        break;
      default:
        statusColor = AppTheme.textSecondary;
    }
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppTheme.primaryBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Center(
            child: Text(
              name.substring(0, 1),
              style: const TextStyle(
                color: AppTheme.primaryBlue,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textPrimary,
                ),
              ),
              Text(
                '$score% completion rate',
                style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            status,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: statusColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAiInsights() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: AppTheme.accentPurple,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lightbulb,
                  color: Colors.white,
                  size: 14,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'AI Insights',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildInsightItem(
            'Team Alpha is ahead of schedule by 2 days',
            AppTheme.statusSuccess,
          ),
          const SizedBox(height: 15),
          _buildInsightItem(
            'Code review bottleneck detected in Team Beta',
            AppTheme.statusWarning,
          ),
          const SizedBox(height: 15),
          _buildInsightItem(
            'Team Gamma needs additional resources',
            AppTheme.statusError,
          ),
          const SizedBox(height: 15),
          _buildInsightItem(
            'Overall project health: Good',
            AppTheme.statusSuccess,
          ),
        ],
      ),
    );
  }

  Widget _buildInsightItem(String text, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 14, color: AppTheme.textTertiary),
          ),
        ),
      ],
    );
  }
}
