import 'package:flutter/material.dart';
import '../../widgets/team_member_layout.dart';
import '../../theme/app_theme.dart';
import '../../navigation/routes.dart';

/// Member Task Detail Screen
/// Matches member task detail.html
class MemberTaskDetailScreen extends StatefulWidget {
  const MemberTaskDetailScreen({super.key});

  @override
  State<MemberTaskDetailScreen> createState() => _MemberTaskDetailScreenState();
}

class _MemberTaskDetailScreenState extends State<MemberTaskDetailScreen> {
  String _taskStatus = 'Pending';
  final List<bool> _checklistStates = [false, false, false, false];
  final List<String> _checklistLabels = [
    'Reproduce the timeout issue locally',
    'Check Firebase Console token settings',
    'Implement auto-refresh token logic',
    'Verify fix with 10 min test run',
  ];

  void _updateChecklistState(int index, bool isChecked) {
    setState(() {
      _checklistStates[index] = isChecked;

      // Check if all items are completed
      if (_checklistStates.every((state) => state)) {
        _taskStatus = 'Ready for Review';
      }
    });
  }

  void _startTask() {
    setState(() {
      _taskStatus = 'In Progress';
    });
  }

  @override
  Widget build(BuildContext context) {
    return TeamMemberLayout(
      currentRoute: Routes
          .memberDashboard, // Keep 'Dashboard' or 'My Tasks' active depending on entry context
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back Link
            InkWell(
              onTap: () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.arrow_back,
                      size: 16,
                      color: AppTheme.textSecondary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Back to Project',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Task Header
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '#T13 ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'monospace',
                                      color: AppTheme.textSecondary,
                                      backgroundColor: AppTheme.backgroundLight,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' Fix Login Session Timeout Bug',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.textPrimary,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 15),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              runSpacing: 10,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.warningLight,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: const BoxDecoration(
                                          color: AppTheme.warningAlt,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Medium Priority',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: AppTheme.warningDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 15),
                                RichText(
                                  text: TextSpan(
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: AppTheme.textSecondary,
                                      fontFamily: 'Inter',
                                    ),
                                    children: [
                                      const TextSpan(text: 'Due: '),
                                      TextSpan(
                                        text: 'Tomorrow, 5:00 PM',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 15),
                                RichText(
                                  text: TextSpan(
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: AppTheme.textSecondary,
                                      fontFamily: 'Inter',
                                    ),
                                    children: [
                                      const TextSpan(text: 'Assigned to: '),
                                      TextSpan(
                                        text: 'You',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 20),
                      // Status Dropdown
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.infoLight,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.primaryBlue),
                        ),
                        child: DropdownButton<String>(
                          value: _taskStatus,
                          icon: const Icon(
                            Icons.arrow_drop_down,
                            color: AppTheme.primaryBlue,
                          ),
                          underline: Container(),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primaryBlue,
                            fontFamily: 'Inter',
                          ),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() {
                                _taskStatus = newValue;
                              });
                            }
                          },
                          items:
                              [
                                'Pending',
                                'In Progress',
                                'Ready for Review',
                                'Completed',
                              ].map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Content Grid
            LayoutBuilder(
              builder: (context, constraints) {
                // Determine if split layout
                // bool isWide = constraints.maxWidth > 800;

                // For this specific screen, the HTML shows a 2-column grid but right column is empty/hidden
                // We'll mimic that by just having the main column take full width or structure it if we add side content later

                return Column(
                  children: [
                    // Main Tasks Card
                    Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppTheme.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _SectionHeader(title: 'Description'),
                          const SizedBox(height: 15),
                          Text(
                            'Users are reporting being logged out randomly after approximately 5 minutes of activity. This seems to be an issue with the JWT token refresh logic in the frontend or the expiration time setting in the backend config.\n\nPlease investigate the `auth_provider.dart` and verify the token lifetime in Firebase settings.',
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.6,
                              color: AppTheme.textDark,
                            ),
                          ),
                          const SizedBox(height: 30),

                          _SectionHeader(title: 'Prerequisites (Dependencies)'),
                          const SizedBox(height: 15),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.backgroundVeryLight,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppTheme.borderColor),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: const BoxDecoration(
                                    color: AppTheme.successBright,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  '#T05 Setup Firebase Auth',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: AppTheme.textTertiary,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  'View',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppTheme.primaryBlue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Checklist Card
                    Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppTheme.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _SectionHeader(title: 'Checklist'),
                              if (_taskStatus == 'Pending')
                                ElevatedButton.icon(
                                  onPressed: _startTask,
                                  icon: const Icon(Icons.play_arrow, size: 16),
                                  label: const Text('Start'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.primaryBlue,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    textStyle: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          ...List.generate(_checklistLabels.length, (index) {
                            return _ChecklistItem(
                              label: _checklistLabels[index],
                              isChecked: _checklistStates[index],
                              onChanged: (isChecked) =>
                                  _updateChecklistState(index, isChecked),
                            );
                          }),
                        ],
                      ),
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

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Divider(height: 1, color: AppTheme.backgroundLight),
      ],
    );
  }
}

class _ChecklistItem extends StatelessWidget {
  final String label;
  final bool isChecked;
  final ValueChanged<bool> onChanged;

  const _ChecklistItem({
    required this.label,
    required this.isChecked,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!isChecked),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: isChecked ? AppTheme.primaryBlue : Colors.white,
                border: Border.all(
                  color: isChecked
                      ? AppTheme.primaryBlue
                      : AppTheme.borderLight,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: isChecked
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(fontSize: 16, color: AppTheme.textTertiary),
              ),
            ),
            if (isChecked)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.successLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Completed',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.successDark,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
