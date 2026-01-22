import 'package:flutter/material.dart';
import '../../widgets/team_lead_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Project Details Screen
/// Matches running project details.html
class ProjectDetailsScreen extends StatelessWidget {
  const ProjectDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TeamLeadLayout(
      currentRoute: Routes.runningProjectDetails,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            // Project Header
            const _ProjectHeader(),
            const SizedBox(height: 25),

            // Stats Row
            const _StatsRow(),
            const SizedBox(height: 25),

            // Grid Layout (Responsive)
            LayoutBuilder(
              builder: (context, constraints) {
                // Determine if we should split into two columns (Main + Side)
                // or stack them vertically for smaller screens.
                // HTML sidebar width is ~260, main content is flex.
                // Let's assume > 1100px allows for side-by-side effectively.
                bool isWide = constraints.maxWidth > 1000;

                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Main Column (Graph & Tasks)
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: const [
                            _VelocityChartCard(),
                            SizedBox(height: 25),
                            _ActiveTasksList(),
                          ],
                        ),
                      ),
                      const SizedBox(width: 25),
                      // Side Column (Health & Team)
                      Expanded(
                        flex: 1,
                        child: Column(
                          children: const [
                            _ProjectHealthCard(),
                            SizedBox(height: 20),
                            _TeamSummaryCard(),
                            SizedBox(height: 20),
                            _GitHubDetailsButton(),
                          ],
                        ),
                      ),
                    ],
                  );
                } else {
                  // Stacked Layout
                  return Column(
                    children: const [
                      _VelocityChartCard(),
                      SizedBox(height: 25),
                      _ProjectHealthCard(),
                      SizedBox(height: 20),
                      _TeamSummaryCard(),
                      SizedBox(height: 20),
                      _GitHubDetailsButton(),
                      SizedBox(height: 25),
                      _ActiveTasksList(),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// SUB-WIDGETS
// -----------------------------------------------------------------------------

class _ProjectHeader extends StatelessWidget {
  const _ProjectHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title Area
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'E-Commerce App (FYP)',
                    style: TextStyle(
                      fontSize: 28, // ~1.8rem
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(width: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.successLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Active',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.successDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                'A full-stack e-commerce platform with AI recommendation engine. Hosted on Firebase with Flutter frontend.',
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Text(
                    '📅 Due: Nov 20, 2025',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 20),
                  InkWell(
                    onTap: () {
                      // TODO: Open URL
                    },
                    child: const Text(
                      '🔗 github.com/shujaat/ecommerce',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        // Header Actions
        Row(
          children: [
            OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, Routes.editProjectDetails),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                side: BorderSide(color: AppTheme.borderLight),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                foregroundColor: AppTheme.textTertiary,
              ),
              child: const Text('Edit Details'),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, Routes.manageTask),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Manage Tasks'),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Switch to column on very small screens, usually row
        return Row(
          children: [
            Expanded(
              child: _StatBox(
                icon: Icons.assignment,
                color: AppTheme.primaryBlue,
                bgColor: AppTheme.infoLight,
                value: '24',
                label: 'Total Tasks',
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _StatBox(
                icon: Icons.access_time_filled,
                color: AppTheme.warningBright,
                bgColor: AppTheme.warningLight,
                value: '5',
                label: 'Pending / Active',
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _StatBox(
                icon: Icons.check_circle,
                color: AppTheme.successDark,
                bgColor: AppTheme.successLight,
                value: '19',
                label: 'Completed',
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color bgColor;
  final String value;
  final String label;

  const _StatBox({
    required this.icon,
    required this.color,
    required this.bgColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppTheme.backgroundVeryLight,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              Text(
                label,
                style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _VelocityChartCard extends StatelessWidget {
  const _VelocityChartCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Project Velocity (Burndown)',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              DropdownButton<String>(
                value: 'Last 30 Days',
                underline: Container(),
                icon: const Icon(
                  Icons.arrow_drop_down,
                  color: AppTheme.textSecondary,
                ),
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                ),
                items: ['Last 30 Days'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (_) {},
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 250,
            width: double.infinity,
            child: CustomPaint(painter: _ChartPainter()),
          ),
        ],
      ),
    );
  }
}

// Simple Mock Chart Painter to mimic Chart.js
class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color = AppTheme.primaryBlue
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final paintFill = Paint()
      ..color = AppTheme.primaryBlue.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    final paintIdeal = Paint()
      ..color = AppTheme.chartMuted
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Data points: [5, 12, 19, 24] over 4 weeks
    // Ideal: [6, 12, 18, 24]

    final w = size.width;
    final h = size.height;
    final stepX = w / 3;
    final maxY = 25.0; // max value slightly above 24

    // Helper to map value to Y coordinate (inverted)
    double mapY(double val) => h - (val / maxY * h);

    // Default Labels handled by simple text? or just simple lines
    // Draw Grid (Horizontal)
    final gridPaint = Paint()
      ..color = Colors.grey.withOpacity(0.1)
      ..strokeWidth = 1;
    for (int i = 0; i <= 5; i++) {
      double y = h / 5 * i;
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    // IDEAL LINE (Dashed - simulated by drawing segments)
    // Points: (0, 6), (1, 12), (2, 18), (3, 24)
    final idealPath = Path();
    idealPath.moveTo(0, mapY(6));
    idealPath.lineTo(stepX, mapY(12));
    idealPath.lineTo(stepX * 2, mapY(18));
    idealPath.lineTo(stepX * 3, mapY(24));

    // Draw dashed line manually strictly for visual look
    // A simplified solid gray line for "Ideal" is acceptable if dash is complex
    canvas.drawPath(idealPath, paintIdeal);

    // ACTUAL DATA LINE (Blue, Curved)
    final path = Path();
    path.moveTo(0, mapY(5));
    // Bezier curves roughly mapping to points
    path.cubicTo(stepX * 0.5, mapY(5), stepX * 0.5, mapY(12), stepX, mapY(12));
    path.cubicTo(
      stepX * 1.5,
      mapY(12),
      stepX * 1.5,
      mapY(19),
      stepX * 2,
      mapY(19),
    );
    path.cubicTo(
      stepX * 2.5,
      mapY(19),
      stepX * 2.5,
      mapY(24),
      stepX * 3,
      mapY(24),
    );

    canvas.drawPath(path, paintLine);

    // FILL
    path.lineTo(w, h); // bottom right
    path.lineTo(0, h); // bottom left
    path.close();
    canvas.drawPath(path, paintFill);

    // Draw dots
    final dotPaint = Paint()..color = AppTheme.primaryBlue;
    canvas.drawCircle(Offset(0, mapY(5)), 4, dotPaint);
    canvas.drawCircle(Offset(stepX, mapY(12)), 4, dotPaint);
    canvas.drawCircle(Offset(stepX * 2, mapY(19)), 4, dotPaint);
    canvas.drawCircle(Offset(stepX * 3, mapY(24)), 4, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ActiveTasksList extends StatelessWidget {
  const _ActiveTasksList();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Active Tasks',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                InkWell(
                  onTap: () => Navigator.pushNamed(context, Routes.manageTask),
                  child: const Text(
                    'View All Tasks',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: AppTheme.borderColor),
          _TaskRow(
            title: 'Integrate Stripe Payment Gateway',
            meta: 'Priority: High • Due Today',
            assignee: 'SHUJAAT',
            chatCount: 3,
            isDone: false,
          ),
          Divider(height: 1, color: AppTheme.borderColor),
          _TaskRow(
            title: 'Fix Login Session Timeout Bug',
            meta: 'Priority: Med • Due Tomorrow',
            assignee: 'ABDUL REHMAN',
            chatCount: 0,
            isDone: false,
          ),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  final String title;
  final String meta;
  final String assignee;
  final int chatCount;
  final bool isDone;

  const _TaskRow({
    required this.title,
    required this.meta,
    required this.assignee,
    required this.chatCount,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, Routes.editTask),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            // Status Circle
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDone ? AppTheme.successBright : AppTheme.borderLight,
                  width: 2,
                ),
                color: isDone ? AppTheme.successBright : Colors.transparent,
              ),
            ),
            const SizedBox(width: 15),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    meta,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.chartMuted,
                    ),
                  ),
                ],
              ),
            ),
            // Right Side: Chat & Assignee
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.transparent, // or hover color
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        size: 16,
                        color: AppTheme.chartMuted,
                      ),
                      if (chatCount > 0) ...[
                        const SizedBox(width: 4),
                        Text(
                          '$chatCount',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.chartMuted,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.backgroundLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    assignee,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProjectHealthCard extends StatelessWidget {
  const _ProjectHealthCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryBlueDark, AppTheme.primaryBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Project Health',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'AI Analyzed',
                  style: TextStyle(fontSize: 11, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            '85%',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w800,
              color: AppTheme.infoAlt,
            ),
          ),
          const Text(
            'On Track',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.infoBorder,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.only(top: 15),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Colors.white.withOpacity(0.2)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _HealthMetric(value: '15', label: 'Days Left'),
                _HealthMetric(value: '5', label: 'Tasks Left'),
                _HealthMetric(value: '1.2', label: 'Tasks/Day'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(Icons.auto_awesome, color: AppTheme.infoBorder, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Based on your current velocity (1.2 tasks/day), you are projected to finish 3 days ahead of the Nov 20 deadline.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: AppTheme.infoAlt,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HealthMetric extends StatelessWidget {
  final String value;
  final String label;

  const _HealthMetric({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppTheme.infoLight),
        ),
      ],
    );
  }
}

class _TeamSummaryCard extends StatelessWidget {
  const _TeamSummaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Team (3)',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              InkWell(
                onTap: () =>
                    Navigator.pushNamed(context, Routes.projectTeamGrid),
                child: const Text(
                  'Manage',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.primaryBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: const [
              _MiniAvatar(text: 'SK', color: AppTheme.primaryBlue),
              SizedBox(width: 10),
              _MiniAvatar(text: 'AR', color: AppTheme.statusError),
              SizedBox(width: 10),
              _MiniAvatar(text: 'JD', color: AppTheme.statusWarning),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniAvatar extends StatelessWidget {
  final String text;
  final Color color;

  const _MiniAvatar({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 35,
      height: 35,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _GitHubDetailsButton extends StatelessWidget {
  const _GitHubDetailsButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, Routes.githubDetail),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.githubDark, // GitHub Dark
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.code, size: 20),
            SizedBox(width: 10),
            Text(
              'View GitHub Details',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
