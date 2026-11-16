import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/project_model.dart';
import '../../data/portfolio_data/portfolio_config.dart';
import '../pages/case_study_page.dart';
import '../pages/reliable_checkout_case_study_page.dart';
import '../widgets/interactive_demo_dialog.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, webOnlyWindowName: '_blank');
    }
  }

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
          Wrap(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: AppColors.accentGreen.withValues(alpha: 0.3),
                  ),
                ),
                child: const Text(
                  'ENGINEERING PROOF & CASE STUDIES',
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
                final childAspectRatio = isTablet ? 0.72 : 0.78;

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
          ? Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  project.imagePath!,
                  fit: BoxFit.cover,
                ),
                if (project.liveDemoRouteOrUrl != null)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.touch_app_rounded, size: 12, color: AppColors.accentGreen),
                          SizedBox(width: 4),
                          Text(
                            'INTERACTIVE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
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

          // Production Proof Chips
          if (project.productionMetrics.isNotEmpty) ...[
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: project.productionMetrics.take(2).map((metric) {
                  return Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.lightGreen,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: AppColors.accentGreen.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.verified_rounded,
                          size: 11,
                          color: AppColors.accentGreen,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          metric,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.accentGreen,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],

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

          // High-Conversion Action Buttons
          if (project.liveDemoRouteOrUrl != null)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      _navigateToCaseStudy(context, project);
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 42),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    child: const Text('View Case Study', style: TextStyle(fontSize: 12)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (project.liveDemoRouteOrUrl == 'checkout-demo') {
                        InteractiveDemoDialog.show(
                          context,
                          title: project.name,
                          subtitle: 'Deterministic Failure Recovery Flow',
                        );
                      } else {
                        _launchUrl(project.liveDemoRouteOrUrl!);
                      }
                    },
                    icon: const Icon(Icons.touch_app_rounded, size: 14),
                    label: const Text('Try Demo', style: TextStyle(fontSize: 12)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentGreen,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 42),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
                ),
              ],
            )
          else
            OutlinedButton(
              onPressed: () {
                _navigateToCaseStudy(context, project);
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

  void _navigateToCaseStudy(BuildContext context, Project project) {
    if (project.id == 'cdcare-reliable-checkout') {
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
  }
}
