import '../models/teardown_model.dart';

class TeardownsData {
  static const List<AppTeardown> audits = [
    AppTeardown(
      id: 'teardown-checkout-resilience',
      title: 'Fintech Checkout & Address Submission Resilience',
      appCategory: 'Fintech & Mobile Commerce',
      frictionIdentified:
          'Indeterminate spinner on erratic mobile network dropouts, unhandled 10s+ API timeouts, and input field wiping upon request failure.',
      engineeringFix:
          'Implemented a deterministic Riverpod state machine, 10s strict timeout interceptors, and decoupled form controller memory ensuring 100% data preservation on one-tap retry.',
      beforeMetric: 'Indeterminate Spinner',
      afterMetric: '0s Hung States (100% Preserved)',
      metricLabel: 'State Reliability',
      summary:
          'Proactive audit of high-intent mobile checkout flows. Prototyped and verified with 29 automated tests across network drops, timeouts, and 500 error simulations.',
      videoUrl: 'https://github.com/Muhammad-Bashir24/cdcare',
      interactiveDemoType: 'checkout',
    ),
    AppTeardown(
      id: 'teardown-memory-rendering',
      title: 'E-Commerce Infinite Scroll & Image Memory Profiling',
      appCategory: 'E-Commerce & Media Feeds',
      frictionIdentified:
          'Scroll drops from 60fps to 38fps and OOM (Out Of Memory) crash risks on 2GB RAM Android devices due to full-resolution image decoding in memory.',
      engineeringFix:
          'Constrained decode buffer with cacheWidth/cacheHeight image downsampling, RepaintBoundary layer isolation, and custom LRU disk/memory caching.',
      beforeMetric: '38 fps & 180MB RAM',
      afterMetric: 'Stable 60 fps & 46MB RAM',
      metricLabel: 'Scroll Performance',
      summary:
          'Profiling analysis using DevTools Memory and CPU profilers to isolate heavy rebuilds and eliminate raster thread jank during rapid feed fling.',
      videoUrl: 'https://github.com/Muhammad-Bashir24',
      interactiveDemoType: 'performance',
    ),
    AppTeardown(
      id: 'teardown-offline-sync',
      title: 'Real-Time Ride Hailing & Network Dropout State Recovery',
      appCategory: 'Location Services & Real-Time Sync',
      frictionIdentified:
          'Lost WebSocket connection in tunnel or low-signal zones leading to frozen driver maps, duplicated status updates, and desynchronized fare states.',
      engineeringFix:
          'Configured exponential backoff socket auto-reconnection, optimistic local SQLite event journaling, and dead-reckoning coordinate interpolation.',
      beforeMetric: 'Connection Hangs',
      afterMetric: 'Auto-Recover <750ms',
      metricLabel: 'Reconnection Speed',
      summary:
          'Architecture blueprint for mission-critical real-time applications where cellular connection drops cannot be allowed to break live operational state.',
      videoUrl: 'https://github.com/Muhammad-Bashir24',
      interactiveDemoType: 'offline-sync',
    ),
  ];
}
