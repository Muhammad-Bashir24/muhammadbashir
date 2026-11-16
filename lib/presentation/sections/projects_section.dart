import 'package:flutter/material.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/project_model.dart';
import '../../data/portfolio_data/portfolio_config.dart';
import '../pages/case_study_page.dart';
import '../pages/reliable_checkout_case_study_page.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isTablet = ResponsiveLayout.isTablet(context);

    return Container(
      width: double.infinity,
      color: AppColors.lightGreen.withValues(alpha: 0.3),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 64,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Featured Projects',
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
          const SizedBox(height: 48),
          if (isMobile)
            Column(
              children: PortfolioConfig.projects.map((project) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: _buildProjectCard(context, project, isMobile: true),
                );
              }).toList(),
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final childAspectRatio = isTablet ? 0.76 : 0.82;

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 32,
                    mainAxisSpacing: 32,
                    childAspectRatio: childAspectRatio,
                  ),
                  itemCount: PortfolioConfig.projects.length,
                  itemBuilder: (context, index) {
                    final project = PortfolioConfig.projects[index];
                    return _buildProjectCard(
                      context,
                      project,
                      isMobile: false,
                    );
                  },
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(
    BuildContext context,
    Project project, {
    required bool isMobile,
  }) {
    final isCdcare = project.id == 'cdcare-reliable-checkout';

    final imageWidget = Container(
      color: AppColors.borderLight,
      child: project.imagePath != null
          ? Image.asset(
              project.imagePath!,
              fit: BoxFit.cover,
            )
          : Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.lightGreen,
                    AppColors.borderLight.withValues(alpha: 0.4),
                  ],
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isCdcare
                          ? Icons.shopping_bag_outlined
                          : Icons.layers_outlined,
                      size: 48,
                      color: AppColors.accentGreen,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isCdcare ? 'Case Study Prototype' : 'Project Preview',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: AppColors.secondaryText,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),
            ),
    );

    final descWidget = Text(
      project.shortDescription,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.secondaryText,
            height: 1.45,
          ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );

    final contentWidget = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: isMobile ? MainAxisSize.min : MainAxisSize.max,
        children: [
          Text(
            project.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                  height: 1.25,
                ),
          ),
          const SizedBox(height: 8),
          if (isMobile) descWidget else Expanded(child: descWidget),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: project.technologies.take(3).map((tech) {
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.lightGreen,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    tech,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.accentGreen,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton(
            onPressed: () {
              if (isCdcare) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ReliableCheckoutCaseStudyPage(),
                  ),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CaseStudyPage(project: project),
                  ),
                );
              }
            },
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 44),
            ),
            child: const Text('View Case Study'),
          ),
        ],
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 180, child: imageWidget),
                contentWidget,
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 2, child: imageWidget),
                Expanded(flex: 3, child: contentWidget),
              ],
            ),
    );
  }
}
