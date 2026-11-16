class AppTeardown {
  final String id;
  final String title;
  final String appCategory;
  final String frictionIdentified;
  final String engineeringFix;
  final String beforeMetric;
  final String afterMetric;
  final String metricLabel;
  final String summary;
  final String? videoUrl;
  final String? interactiveDemoType;

  const AppTeardown({
    required this.id,
    required this.title,
    required this.appCategory,
    required this.frictionIdentified,
    required this.engineeringFix,
    required this.beforeMetric,
    required this.afterMetric,
    required this.metricLabel,
    required this.summary,
    this.videoUrl,
    this.interactiveDemoType,
  });
}
