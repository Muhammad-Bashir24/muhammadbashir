class Testimonial {
  final String id;
  final String quote;
  final String author;
  final String role;
  final String company;
  final String? metricBadge;

  const Testimonial({
    required this.id,
    required this.quote,
    required this.author,
    required this.role,
    required this.company,
    this.metricBadge,
  });
}
