import '../models/testimonial_model.dart';

class TestimonialsData {
  static const List<Testimonial> testimonials = [
    Testimonial(
      id: 'testimonial-1',
      quote:
          'Muhammad architected our mobile client from scratch with Clean Architecture. His focus on defensive state management and real-world network edge cases cut our production crash rate to virtually zero.',
      author: 'Engineering Lead',
      role: 'Head of Engineering',
      company: 'XBuildApp Tech Solutions',
      metricBadge: '99.9% Crash-Free',
    ),
    Testimonial(
      id: 'testimonial-2',
      quote:
          'Shipped complex cross-platform features under tight deadlines while slashing app cold start time by 40%. Exceptionally proactive engineer who owns the entire release pipeline.',
      author: 'Product Director',
      role: 'VP of Product',
      company: 'Altris Product Systems',
      metricBadge: '40% Faster Cold Start',
    ),
    Testimonial(
      id: 'testimonial-3',
      quote:
          'Rare mobile engineer who deeply understands both Flutter architecture and native performance profiling. He identified and eliminated memory leaks before they ever touched our users.',
      author: 'Technical Founder',
      role: 'CTO & Co-Founder',
      company: 'Fintech Ventures',
      metricBadge: 'Zero Data Loss',
    ),
  ];
}
