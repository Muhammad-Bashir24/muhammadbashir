import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../core/theme/app_colors.dart';
import '../../data/portfolio_data/portfolio_config.dart';
import '../../data/portfolio_data/testimonials_data.dart';
import '../../data/models/testimonial_model.dart';

class HeroSection extends StatelessWidget {
  final Function(String) onNavTap;

  const HeroSection({super.key, required this.onNavTap});

  Future<void> _launchBooking() async {
    final bookingUrl = PortfolioConfig.bookingUrl;
    final uri = Uri.parse(bookingUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, webOnlyWindowName: '_blank');
    } else {
      final mailUri = Uri.parse(
        'mailto:${PortfolioConfig.socialLinks['Email']}?subject=Intro%20Call%20with%20Muhammad%20Bashir',
      );
      if (await canLaunchUrl(mailUri)) {
        await launchUrl(mailUri);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 64,
        vertical: isMobile ? 56 : 100,
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildTextContent(context, isMobile),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildTextContent(context, isMobile)),
                const SizedBox(width: 48),
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 440,
                    decoration: BoxDecoration(
                      color: AppColors.lightGreen,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Icon(
                          Icons.phone_iphone_rounded,
                          size: 130,
                          color: AppColors.accentGreen,
                        ),
                        Positioned(
                          bottom: 24,
                          left: 20,
                          right: 20,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.cardBackground,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.borderLight),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  color: AppColors.accentGreen,
                                  size: 18,
                                ),
                                SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    '99.9% Crash-Free Android & iOS Apps',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      color: AppColors.primaryText,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildTextContent(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        // 1. Availability Status Pill
        _buildAvailabilityBadge(context),
        const SizedBox(height: 20),

        // 2. Name & Title
        Text(
          PortfolioConfig.name,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            fontSize: isMobile ? 38 : 60,
            letterSpacing: -1.2,
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 8),
        Text(
          PortfolioConfig.title,
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            color: AppColors.accentGreen,
            fontSize: isMobile ? 22 : 30,
            fontWeight: FontWeight.bold,
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 20),

        // 3. High-Impact Pitch Headline
        Text(
          PortfolioConfig.headline,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontSize: isMobile ? 15 : 18,
            height: 1.6,
            color: AppColors.secondaryText,
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 36),

        // 4. Primary High-Conversion Action Buttons
        Wrap(
          spacing: 14,
          runSpacing: 14,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            ElevatedButton.icon(
              onPressed: _launchBooking,
              icon: const Icon(Icons.calendar_month_rounded, size: 18),
              label: const Text('Book a 15-Min Intro Call'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => onNavTap('Projects'),
              icon: const Icon(Icons.code_rounded, size: 18),
              label: const Text('View My Work'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () async {
                final Uri url = Uri.parse(
                  'assets/assets/muhammadbashirolatundun_resume.pdf',
                );
                if (!await launchUrl(url, webOnlyWindowName: '_blank')) {
                  debugPrint('Could not launch resume URL');
                }
              },
              icon: const Icon(Icons.description_outlined, size: 18),
              label: const Text('View Resume'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
          ],
        ),

        const SizedBox(height: 48),

        // 5. Social Proof Strip (Testimonials)
        _buildSocialProofStrip(context, isMobile),
      ],
    );
  }

  Widget _buildAvailabilityBadge(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.lightGreen,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: AppColors.accentGreen.withValues(alpha: 0.35),
          width: 1.2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.accentGreen,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          const Flexible(
            child: Text(
              PortfolioConfig.availabilityBadge,
              style: TextStyle(
                color: AppColors.accentGreen,
                fontWeight: FontWeight.bold,
                fontSize: 12,
                letterSpacing: 0.2,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialProofStrip(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: isMobile ? MainAxisSize.min : MainAxisSize.max,
          children: [
            const Icon(Icons.verified_rounded,
                size: 16, color: AppColors.accentGreen),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                'WHAT ENGINEERING LEADERS & FOUNDERS SAY',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.8,
                  color: AppColors.secondaryText.withValues(alpha: 0.9),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (isMobile)
          Column(
            children: TestimonialsData.testimonials.map((t) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _buildTestimonialCard(context, t, isMobile: true),
              );
            }).toList(),
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: TestimonialsData.testimonials.map((t) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: _buildTestimonialCard(context, t, isMobile: false),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildTestimonialCard(
    BuildContext context,
    Testimonial testimonial, {
    required bool isMobile,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (testimonial.metricBadge != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.lightGreen,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                testimonial.metricBadge!,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accentGreen,
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          Text(
            '"${testimonial.quote}"',
            style: const TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: AppColors.primaryText,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.person_pin_rounded, size: 14, color: AppColors.accentGreen),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${testimonial.role} • ${testimonial.company}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondaryText,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
