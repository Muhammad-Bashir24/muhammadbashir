import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muhammadbashir_dev/core/theme/app_theme.dart';
import 'package:muhammadbashir_dev/data/portfolio_data/portfolio_config.dart';
import 'package:muhammadbashir_dev/presentation/pages/case_study_page.dart';
import 'package:muhammadbashir_dev/presentation/pages/home_page.dart';
import 'package:muhammadbashir_dev/presentation/pages/reliable_checkout_case_study_page.dart';
import 'package:muhammadbashir_dev/presentation/sections/hero_section.dart';
import 'package:muhammadbashir_dev/presentation/sections/onboarding_blueprint_section.dart';
import 'package:muhammadbashir_dev/presentation/sections/projects_section.dart';
import 'package:muhammadbashir_dev/presentation/sections/teardowns_section.dart';
import 'package:muhammadbashir_dev/presentation/widgets/interactive_demo_dialog.dart';

void main() {
  testWidgets('HomePage renders on mobile screen size',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const HomePage(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(PortfolioConfig.name), findsWidgets);
    expect(find.text('Featured Projects'), findsOneWidget);
  });

  testWidgets('HomePage renders on small mobile screen size (320px)',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const HomePage(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(PortfolioConfig.name), findsWidgets);
    expect(find.text('Featured Projects'), findsOneWidget);
  });
  test('PortfolioConfig contains Reliable Mobile Checkout case study', () {
    final checkoutProject = PortfolioConfig.projects.firstWhere(
      (p) => p.id == 'cdcare-reliable-checkout',
    );

    expect(checkoutProject.name,
        'Reliable Mobile Checkout — Independent Flutter Case Study');
    expect(checkoutProject.githubUrl,
        'https://github.com/Muhammad-Bashir24/cdcare');
    expect(checkoutProject.technologies, contains('Riverpod'));
    expect(checkoutProject.technologies, contains('Flutter'));
    expect(checkoutProject.technologies, contains('Automated Testing'));
  });

  testWidgets('ProjectsSection displays Reliable Checkout card and navigates',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: SingleChildScrollView(child: ProjectsSection()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Verify card is rendered
    expect(find.text('Featured Projects'), findsOneWidget);
    expect(
      find.text('Reliable Mobile Checkout — Independent Flutter Case Study'),
      findsOneWidget,
    );
    expect(find.text('Case Study Prototype'), findsOneWidget);

    // Tap the first "View Case Study" button (which belongs to our checkout study)
    final viewCaseStudyButtons =
        find.widgetWithText(OutlinedButton, 'View Case Study');
    expect(viewCaseStudyButtons, findsWidgets);

    await tester.tap(viewCaseStudyButtons.first);
    await tester.pumpAndSettle();

    // Verify navigation to ReliableCheckoutCaseStudyPage
    expect(find.byType(ReliableCheckoutCaseStudyPage), findsOneWidget);
    expect(find.text('Independent Exploration Disclaimer'), findsOneWidget);
  });

  testWidgets(
      'ProjectsSection navigates to CaseStudyPage for featured project (SendBash)',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: SingleChildScrollView(child: ProjectsSection()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Tap the second "View Case Study" button (which belongs to SendBash)
    final viewCaseStudyButtons =
        find.widgetWithText(OutlinedButton, 'View Case Study');
    expect(viewCaseStudyButtons, findsWidgets);

    await tester.tap(viewCaseStudyButtons.at(1));
    await tester.pumpAndSettle();

    // Verify navigation to CaseStudyPage with unified rich design
    expect(find.byType(CaseStudyPage), findsOneWidget);
    expect(find.text('FEATURED CASE STUDY'), findsOneWidget);
    expect(find.text('SendBash'), findsWidgets);
    expect(find.text('1. Overview'), findsOneWidget);
  });

  testWidgets('CaseStudyPage renders redesigned case study UI with all sections',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    final sendBashProject = PortfolioConfig.projects.firstWhere(
      (p) => p.id == 'sendbash',
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: CaseStudyPage(project: sendBashProject),
      ),
    );
    await tester.pumpAndSettle();

    // Hero & Badges
    expect(find.text('FEATURED CASE STUDY'), findsOneWidget);
    expect(find.text('FLUTTER'), findsOneWidget);
    expect(find.text('PRODUCTION PROJECT'), findsOneWidget);

    // Metadata
    expect(find.text('Role'), findsOneWidget);
    expect(find.text('Architecture'), findsWidgets);
    expect(find.text('Tech Stack'), findsOneWidget);

    // Numbered Section Headers matching CDcare style
    expect(find.text('1. Overview'), findsOneWidget);
    expect(find.text('2. The Problem'), findsOneWidget);
    expect(find.text('3. The Solution'), findsOneWidget);
    expect(find.text('4. Key Features'), findsOneWidget);
    expect(
      find.text('5. Architecture & Technical Implementation'),
      findsOneWidget,
    );
    expect(
      find.text('6. Engineering Challenges & Solutions'),
      findsOneWidget,
    );
    expect(
      find.text('7. Project Availability & Links'),
      findsOneWidget,
    );

    // Solution Pillars
    expect(find.text('Solution Strategy 1'), findsOneWidget);
    expect(find.text('Solution Strategy 2'), findsOneWidget);

    // Challenge & Solution Cards
    expect(find.text('CHALLENGE 1'), findsOneWidget);
    expect(find.text('CHALLENGE 2'), findsOneWidget);
    expect(find.text('SOLUTION'), findsWidgets);

    // Architecture container
    expect(
      find.text('System Architecture & Engineering Highlights'),
      findsOneWidget,
    );
  });

  testWidgets('ReliableCheckoutCaseStudyPage renders all required sections',
      (WidgetTester tester) async {
    // Provide adequate surface size for desktop rendering
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const ReliableCheckoutCaseStudyPage(),
      ),
    );
    await tester.pumpAndSettle();

    // Verify Title & Hero
    expect(find.text('Reliable Mobile Checkout'), findsOneWidget);
    expect(find.text('INDEPENDENT FLUTTER CASE STUDY'), findsOneWidget);

    // Verify Mandatory Disclaimer
    expect(find.text('Independent Exploration Disclaimer'), findsOneWidget);

    // Verify Sections
    expect(find.text('1. Overview'), findsOneWidget);
    expect(find.text('2. Problem Observed'), findsOneWidget);
    expect(find.text('3. Proposed Solution'), findsOneWidget);
    expect(find.text('4. Key Features'), findsOneWidget);
    expect(find.text('5. Technical Implementation'), findsOneWidget);
    expect(find.text('6. Testing (29 Tests Passed)'), findsOneWidget);
    expect(find.text('7. Screenshots & Demo'), findsOneWidget);
    expect(find.text('8. GitHub Repository'), findsOneWidget);
    expect(find.text('9. Lessons Learned'), findsOneWidget);

    // Verify Placeholders are present
    expect(find.text('DEMO VIDEO PLACEHOLDER'), findsOneWidget);
    expect(find.text('STEP 1'), findsOneWidget);
    expect(find.text('STEP 2'), findsOneWidget);
    expect(find.text('STEP 3'), findsOneWidget);

    // Verify GitHub Action
    expect(find.text('Explore Repository on GitHub'), findsOneWidget);

    // Verify Executive Summary Grid & Demo CTA
    expect(find.text('Executive & Technical Architecture Summary'), findsOneWidget);
    expect(find.text('Try Live Interactive Demo in Browser'), findsOneWidget);
  });

  testWidgets(
      'HeroSection renders availability badge, intro booking CTA, and social proof testimonials',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: SingleChildScrollView(
            child: HeroSection(onNavTap: (_) {}),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Verify Availability Chip
    expect(find.text(PortfolioConfig.availabilityBadge), findsOneWidget);

    // Verify High-Impact Positioning Copy
    expect(find.text(PortfolioConfig.headline), findsOneWidget);

    // Verify Primary CTA
    expect(find.text('Book a 15-Min Intro Call'), findsOneWidget);

    // Verify Social Proof Strip Header & Testimonials
    expect(
      find.text('WHAT ENGINEERING LEADERS & FOUNDERS SAY'),
      findsOneWidget,
    );
    expect(
      find.text('Head of Engineering • XBuildApp Tech Solutions'),
      findsOneWidget,
    );
    expect(
      find.text('VP of Product • Altris Product Systems'),
      findsOneWidget,
    );
  });

  testWidgets('TeardownsSection renders proactive audits and triggers dialog',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: SingleChildScrollView(
            child: TeardownsSection(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('App Teardowns & Performance Audits'), findsOneWidget);
    expect(find.text('PROACTIVE ENGINEERING'), findsOneWidget);
    expect(
      find.text('Fintech Checkout & Address Submission Resilience'),
      findsOneWidget,
    );

    // Tap "Try Interactive Prototype" button to verify modal opens
    final prototypeButtons =
        find.widgetWithText(ElevatedButton, 'Try Interactive Prototype');
    expect(prototypeButtons, findsWidgets);

    await tester.tap(prototypeButtons.first);
    await tester.pumpAndSettle();

    expect(find.byType(InteractiveDemoDialog), findsOneWidget);
    expect(find.text('Timeout (10s)'), findsOneWidget);
    expect(find.text('Network Drop'), findsOneWidget);
  });

  testWidgets(
      'OnboardingBlueprintSection renders 3-step timeline and hiring CTA',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: SingleChildScrollView(
            child: OnboardingBlueprintSection(onNavTap: (_) {}),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Week-1 Onboarding Blueprint'), findsOneWidget);
    expect(
      find.text('ZERO-FRICTION HIRING FOR CTOS & FOUNDERS'),
      findsOneWidget,
    );
    expect(find.text('DAYS 1 — 2'), findsOneWidget);
    expect(find.text('DAYS 3 — 5'), findsOneWidget);
    expect(find.text('WEEK 2+'), findsOneWidget);
    expect(find.text('Audit & Setup'), findsOneWidget);
    expect(find.text('First Production Win'), findsOneWidget);
    expect(find.text('Full Feature Ownership'), findsOneWidget);
    expect(find.text('Schedule Intro Call'), findsOneWidget);
  });

  testWidgets(
      'InteractiveDemoDialog simulates fault injection and state preservation',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: InteractiveDemoDialog(
            title: 'Test Checkout Dialog',
            subtitle: 'Resilience Test',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Verify initial inputs and status
    expect(find.text('14 Adeleke Street, Ikeja'), findsOneWidget);
    expect(find.text('Submit Address (Live Test)'), findsOneWidget);

    // Toggle simulated network drop FilterChip
    final networkDropChip = find.text('Network Drop');
    await tester.tap(networkDropChip);
    await tester.pumpAndSettle();

    // Tap submit to trigger simulated fault
    await tester.tap(find.text('Submit Address (Live Test)'));
    await tester.pump(const Duration(milliseconds: 1000));
    await tester.pumpAndSettle();

    // Verify error state banner rendered with one-tap retry
    expect(
      find.text(
          'Network connection dropped. Form state is 100% preserved. Tap Retry when reconnected.'),
      findsOneWidget,
    );
    expect(find.text('One-Tap Retry (Preserve Form)'), findsOneWidget);

    // Form input MUST be 100% preserved
    expect(find.text('14 Adeleke Street, Ikeja'), findsOneWidget);

    // Turn off error simulation chip and tap retry
    await tester.tap(networkDropChip);
    await tester.pumpAndSettle();

    await tester.tap(find.text('One-Tap Retry (Preserve Form)'));
    await tester.pump(const Duration(milliseconds: 1000));
    await tester.pumpAndSettle();

    // Verify order progression and success
    expect(find.text('Address Verified & Confirmed'), findsOneWidget);
  });
}
