import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../core/theme/app_colors.dart';
import '../../data/portfolio_data/portfolio_config.dart';

class OnboardingBlueprintSection extends StatelessWidget {
  final Function(String) onNavTap;

  const OnboardingBlueprintSection({super.key, required this.onNavTap});

  Future<void> _launchBooking() async {
    final uri = Uri.parse(PortfolioConfig.bookingUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, webOnlyWindowName: '_blank');
    } else {
      onNavTap('Contact');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    final steps = [
      {
        'badge': 'DAYS 1 — 2',
        'title': 'Audit & Setup',
        'icon': Icons.search_rounded,
        'desc':
            'Codebase architecture audit, local/CI/CD setup, dependency health check, and crash log / memory profiling on real Android & iOS devices.',
        'deliverables': [
          'Full Architecture & State Audit',
          'Automated CI Pipeline Verification',
          'Memory & Performance Baseline Report',
        ],
      },
      {
        'badge': 'DAYS 3 — 5',
        'title': 'First Production Win',
        'icon': Icons.bolt_rounded,
        'desc':
            'Ship first verified bug fix, startup latency optimization, or critical UI enhancement to staging/internal test track.',
        'deliverables': [
          'First Staging/TestFlight PR Merged',
          'Startup Speed / Jank Patch',
          'Team Code Review Alignment',
        ],
      },
      {
        'badge': 'WEEK 2+',
        'title': 'Full Feature Ownership',
        'icon': Icons.rocket_launch_rounded,
        'desc':
            'End-to-end mobile feature leadership: from API contracts & offline caching to automated testing and Google Play / App Store release.',
        'deliverables': [
          'Autonomous Sprint Execution',
          'Defensive Network & Offline States',
          'Store Deployment & Monitoring',
        ],
      },
    ];

    return Container(
      width: double.infinity,
      color: AppColors.lightGreen.withValues(alpha: 0.25),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 64,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.lightGreen,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'ZERO-FRICTION HIRING FOR CTOS & FOUNDERS',
                  style: TextStyle(
                    color: AppColors.accentGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Week-1 Onboarding Blueprint',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 16),
          Container(
            width: 60,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.accentGreen,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'How I integrate immediately into your engineering sprint and deliver measurable impact from day one.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(height: 48),

          // 3-Step Timeline
          if (isMobile)
            Column(
              children: steps.map((s) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: _buildStepCard(context, s, isMobile: true),
                );
              }).toList(),
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: steps.map((s) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: _buildStepCard(context, s, isMobile: false),
                  ),
                );
              }).toList(),
            ),

          const SizedBox(height: 48),

          // High-Conversion Callout Bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.accentGreen.withValues(alpha: 0.35),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentGreen.withValues(alpha: 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ready to accelerate your mobile roadmap?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryText,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Available for contract engagements and high-impact full-time mobile engineering roles.',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.secondaryText,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _launchBooking,
                        icon: const Icon(Icons.calendar_month_rounded, size: 18),
                        label: const Text('Schedule Intro Call'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accentGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 16),
                          textStyle:
                              const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ready to accelerate your mobile roadmap?',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryText,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Available for contract engagements and high-impact full-time mobile engineering roles.',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      ElevatedButton.icon(
                        onPressed: _launchBooking,
                        icon: const Icon(Icons.calendar_month_rounded, size: 18),
                        label: const Text('Schedule Intro Call'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accentGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 16),
                          textStyle:
                              const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard(
    BuildContext context,
    Map<String, dynamic> step, {
    required bool isMobile,
  }) {
    final deliverables = step['deliverables'] as List<String>;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.lightGreen,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  step['badge'] as String,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accentGreen,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              Icon(
                step['icon'] as IconData,
                color: AppColors.accentGreen,
                size: 24,
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            step['title'] as String,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            step['desc'] as String,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.secondaryText,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          const Divider(height: 1, color: AppColors.borderLight),
          const SizedBox(height: 14),
          ...deliverables.map((d) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.accentGreen,
                      size: 15,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      d,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
