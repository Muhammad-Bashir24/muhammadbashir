import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class InteractiveDemoDialog extends StatefulWidget {
  final String title;
  final String subtitle;

  const InteractiveDemoDialog({
    super.key,
    required this.title,
    required this.subtitle,
  });

  static void show(BuildContext context, {required String title, required String subtitle}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => InteractiveDemoDialog(
        title: title,
        subtitle: subtitle,
      ),
    );
  }

  @override
  State<InteractiveDemoDialog> createState() => _InteractiveDemoDialogState();
}

class _InteractiveDemoDialogState extends State<InteractiveDemoDialog> {
  final _addressController = TextEditingController(text: '14 Adeleke Street, Ikeja');
  final _phoneController = TextEditingController(text: '+234 803 123 4567');
  
  bool _simulateTimeout = false;
  bool _simulateNetworkDrop = false;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isSuccess = false;

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _triggerSubmission() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _isSuccess = false;
    });

    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    if (_simulateTimeout) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Request Timeout (10s limit exceeded). Tap Retry to resubmit without losing your address data.';
      });
    } else if (_simulateNetworkDrop) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Network connection dropped. Form state is 100% preserved. Tap Retry when reconnected.';
      });
    } else {
      setState(() {
        _isLoading = false;
        _isSuccess = true;
      });
    }
  }

  void _resetFlow() {
    setState(() {
      _isLoading = false;
      _errorMessage = null;
      _isSuccess = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 32,
        vertical: 24,
      ),
      child: Container(
        width: isMobile ? double.infinity : 480,
        constraints: BoxConstraints(maxHeight: size.height * 0.88),
        decoration: BoxDecoration(
          color: AppColors.primaryBackground,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.borderLight, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 32,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Phone Frame Top Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: const BoxDecoration(
                color: Color(0xFF1E293B),
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.accentGreen.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.phone_iphone_rounded,
                      color: AppColors.accentGreen,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white70, size: 20),
                    tooltip: 'Close Demo',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

            // Demo Body Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Simulation Edge-Case Injector Bar
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.lightGreen,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.accentGreen.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.tune_rounded,
                                  size: 16, color: AppColors.accentGreen),
                              SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  'Fault Injection Simulator (Test Edge Cases)',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryText,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              FilterChip(
                                label: const Text('Timeout (10s)', style: TextStyle(fontSize: 11)),
                                selected: _simulateTimeout,
                                onSelected: (val) {
                                  setState(() {
                                    _simulateTimeout = val;
                                    if (val) _simulateNetworkDrop = false;
                                  });
                                },
                              ),
                              FilterChip(
                                label: const Text('Network Drop', style: TextStyle(fontSize: 11)),
                                selected: _simulateNetworkDrop,
                                onSelected: (val) {
                                  setState(() {
                                    _simulateNetworkDrop = val;
                                    if (val) _simulateTimeout = false;
                                  });
                                },
                              ),
                              if (_isSuccess || _errorMessage != null)
                                ActionChip(
                                  avatar: const Icon(Icons.refresh_rounded, size: 14),
                                  label: const Text('Reset', style: TextStyle(fontSize: 11)),
                                  onPressed: _resetFlow,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Success Screen
                    if (_isSuccess)
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.lightGreen,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.accentGreen),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.accentGreen,
                              size: 48,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Address Verified & Confirmed',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppColors.primaryText,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Seamless transition to payment summary without state ambiguity.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.secondaryText,
                              ),
                            ),
                            const SizedBox(height: 16),
                            OutlinedButton.icon(
                              onPressed: _resetFlow,
                              icon: const Icon(Icons.replay_rounded, size: 16),
                              label: const Text('Test Another Edge Case'),
                            ),
                          ],
                        ),
                      )
                    else ...[
                      // Interactive Form
                      const Text(
                        'Delivery Address & Contact',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _addressController,
                        decoration: InputDecoration(
                          labelText: 'Street Address',
                          isDense: true,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _phoneController,
                        decoration: InputDecoration(
                          labelText: 'Phone Number (Verified Format)',
                          isDense: true,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Error Banner
                      if (_errorMessage != null)
                        Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFFCA5A5)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.error_outline_rounded, color: Color(0xFFDC2626), size: 18),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _errorMessage!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFFB91C1C),
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                      // Action Button
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _triggerSubmission,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accentGreen,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  _errorMessage != null ? 'One-Tap Retry (Preserve Form)' : 'Submit Address (Live Test)',
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
