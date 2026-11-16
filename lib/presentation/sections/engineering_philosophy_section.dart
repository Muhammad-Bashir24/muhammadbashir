import 'package:flutter/material.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../core/theme/app_colors.dart';

class EngineeringPhilosophySection extends StatelessWidget {
  const EngineeringPhilosophySection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    final steps = [
      {
        'number': '01',
        'title': 'Understand',
        'desc': 'Understand the product, users and requirements.',
      },
      {
        'number': '02',
        'title': 'Architect',
        'desc': 'Design maintainable and scalable application architecture.',
      },
      {
        'number': '03',
        'title': 'Build',
        'desc': 'Implement clean, reusable and production-ready features.',
      },
      {
        'number': '04',
        'title': 'Test',
        'desc': 'Test functionality, edge cases and reliability.',
      },
      {
        'number': '05',
        'title': 'Optimize',
        'desc': 'Improve performance, UX and maintainability.',
      },
      {
        'number': '06',
        'title': 'Ship',
        'desc': 'Prepare and deploy the application to production.',
      },
    ];

    return Container(
      width: double.infinity,
      color: AppColors.primaryBackground,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 64,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('How I Build', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 16),
          Container(
            width: 60,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.accentGreen,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 48),
          if (isMobile)
            Column(
              children: steps.map((step) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: _buildStepCard(context, step, isMobile: true),
                );
              }).toList(),
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount =
                    ResponsiveLayout.isTablet(context) ? 2 : 3;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 32,
                    mainAxisSpacing: 32,
                    childAspectRatio: 1.5,
                  ),
                  itemCount: steps.length,
                  itemBuilder: (context, index) {
                    final step = steps[index];
                    return _buildStepCard(context, step, isMobile: false);
                  },
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildStepCard(
    BuildContext context,
    Map<String, String> step, {
    required bool isMobile,
  }) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: isMobile ? MainAxisSize.min : MainAxisSize.max,
      children: [
        Text(
          step['number']!,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            color: AppColors.accentGreen.withValues(alpha: 0.5),
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          step['title']!,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        if (isMobile)
          Text(
            step['desc']!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.secondaryText,
            ),
          )
        else
          Expanded(
            child: Text(
              step['desc']!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
      ],
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: content,
    );
  }
}
