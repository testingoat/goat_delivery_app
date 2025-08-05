import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../delivery/domain/entities/delivery.dart';
import '../../../orders/domain/entities/order.dart';

/// Delivery Tracking Screen for Drivers
/// 
/// Shows real-time delivery progress with:
/// - Current delivery status
/// - GPS navigation integration
/// - Customer contact options
/// - Delivery confirmation tools
/// - Issue reporting
class DeliveryTrackingScreen extends ConsumerStatefulWidget {
  final String orderId;
  
  const DeliveryTrackingScreen({
    super.key,
    required this.orderId,
  });

  @override
  ConsumerState<DeliveryTrackingScreen> createState() => _DeliveryTrackingScreenState();
}

class _DeliveryTrackingScreenState extends ConsumerState<DeliveryTrackingScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _progressController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _progressAnimation;
  
  Delivery? _delivery;
  bool _isLoading = true;
  bool _isUpdatingStatus = false;
  
  // Mock delivery data
  final List<DeliveryStep> _deliverySteps = [
    DeliveryStep(
      status: DeliveryStatus.accepted,
      title: 'Order Accepted',
      subtitle: 'You accepted this delivery',
      isCompleted: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
    DeliveryStep(
      status: DeliveryStatus.enRouteToPickup,
      title: 'Going to Pickup',
      subtitle: 'Navigate to restaurant/seller',
      isCompleted: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
    ),
    DeliveryStep(
      status: DeliveryStatus.arrivedAtPickup,
      title: 'Arrived at Pickup',
      subtitle: 'Collect the order',
      isCompleted: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    DeliveryStep(
      status: DeliveryStatus.pickedUp,
      title: 'Order Picked Up',
      subtitle: 'Order collected successfully',
      isCompleted: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
    ),
    DeliveryStep(
      status: DeliveryStatus.enRouteToDelivery,
      title: 'Going to Customer',
      subtitle: 'Navigate to delivery address',
      isCompleted: false,
      isCurrent: true,
    ),
    DeliveryStep(
      status: DeliveryStatus.arrivedAtDelivery,
      title: 'Arrived at Customer',
      subtitle: 'Ready for delivery',
      isCompleted: false,
    ),
    DeliveryStep(
      status: DeliveryStatus.delivered,
      title: 'Order Delivered',
      subtitle: 'Delivery completed',
      isCompleted: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadDeliveryData();
    AppLogger.userAction('delivery_tracking_viewed', {'order_id': widget.orderId});
  }

  void _initializeAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
    
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _pulseAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeOutCubic,
    ));
    
    _progressController.forward();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  Future<void> _loadDeliveryData() async {
    try {
      // TODO: Load real delivery data
      await Future.delayed(const Duration(milliseconds: 800));
      
      setState(() {
        _isLoading = false;
      });
      
    } catch (e) {
      AppLogger.error('Failed to load delivery data', e.toString());
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updateDeliveryStatus(DeliveryStatus newStatus) async {
    if (_isUpdatingStatus) return;
    
    setState(() => _isUpdatingStatus = true);
    
    try {
      // TODO: Call API to update delivery status
      await Future.delayed(const Duration(seconds: 1));
      
      AppLogger.userAction('delivery_status_updated', {
        'order_id': widget.orderId,
        'new_status': newStatus.name,
      });
      
      // Update local state
      setState(() {
        final stepIndex = _deliverySteps.indexWhere((step) => step.status == newStatus);
        if (stepIndex != -1) {
          // Mark current and previous steps as completed
          for (int i = 0; i <= stepIndex; i++) {
            _deliverySteps[i].isCompleted = true;
            _deliverySteps[i].isCurrent = false;
            _deliverySteps[i].timestamp ??= DateTime.now();
          }
          
          // Mark next step as current if exists
          if (stepIndex + 1 < _deliverySteps.length) {
            _deliverySteps[stepIndex + 1].isCurrent = true;
          }
        }
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Status updated to ${newStatus.displayName}'),
            backgroundColor: Colors.green,
          ),
        );
      }
      
    } catch (e) {
      AppLogger.error('Failed to update delivery status', e.toString());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to update status. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isUpdatingStatus = false);
      }
    }
  }

  void _openNavigation() {
    // TODO: Open navigation app
    AppLogger.userAction('navigation_opened', {'order_id': widget.orderId});
  }

  void _callCustomer() {
    // TODO: Call customer
    AppLogger.userAction('customer_called', {'order_id': widget.orderId});
  }

  void _reportIssue() {
    // TODO: Show issue reporting dialog
    AppLogger.userAction('issue_report_opened', {'order_id': widget.orderId});
  }

  void _completeDelivery() {
    // TODO: Navigate to delivery completion screen
    context.go('/driver/delivery/${widget.orderId}/complete');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Delivery #${widget.orderId.substring(0, 8)}'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.phone),
            onPressed: _callCustomer,
            tooltip: 'Call Customer',
          ),
          IconButton(
            icon: const Icon(Icons.report_problem),
            onPressed: _reportIssue,
            tooltip: 'Report Issue',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildDeliveryContent(),
      bottomNavigationBar: _buildActionButtons(),
    );
  }

  Widget _buildDeliveryContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCurrentStatusCard(),
          const SizedBox(height: 24),
          _buildDeliveryProgress(),
          const SizedBox(height: 24),
          _buildQuickActions(),
          const SizedBox(height: 100), // Space for bottom buttons
        ],
      ),
    );
  }

  Widget _buildCurrentStatusCard() {
    final currentStep = _deliverySteps.firstWhere(
      (step) => step.isCurrent,
      orElse: () => _deliverySteps.last,
    );
    
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: currentStep.isCurrent ? _pulseAnimation.value : 1.0,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Icon(
                  _getStatusIcon(currentStep.status),
                  size: 48,
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                Text(
                  currentStep.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  currentStep.subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (currentStep.timestamp != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _formatTime(currentStep.timestamp!),
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 14,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDeliveryProgress() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Delivery Progress',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ..._deliverySteps.asMap().entries.map((entry) {
            final index = entry.key;
            final step = entry.value;
            final isLast = index == _deliverySteps.length - 1;
            
            return _buildProgressStep(step, isLast);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildProgressStep(DeliveryStep step, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: step.isCompleted
                    ? Colors.green
                    : step.isCurrent
                        ? AppColors.primary
                        : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                step.isCompleted
                    ? Icons.check
                    : step.isCurrent
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                size: 16,
                color: step.isCompleted || step.isCurrent
                    ? Colors.white
                    : Colors.grey.shade600,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: step.isCompleted
                    ? Colors.green
                    : Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: step.isCompleted || step.isCurrent
                        ? Colors.black87
                        : Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  step.subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
                if (step.timestamp != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    _formatTime(step.timestamp!),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  icon: Icons.navigation,
                  label: 'Navigate',
                  color: Colors.blue,
                  onPressed: _openNavigation,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  icon: Icons.phone,
                  label: 'Call Customer',
                  color: Colors.green,
                  onPressed: _callCustomer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  icon: Icons.report_problem,
                  label: 'Report Issue',
                  color: Colors.orange,
                  onPressed: _reportIssue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  icon: Icons.camera_alt,
                  label: 'Take Photo',
                  color: Colors.purple,
                  onPressed: () {
                    // TODO: Open camera
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withOpacity(0.1),
        foregroundColor: color,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    final currentStep = _deliverySteps.firstWhere(
      (step) => step.isCurrent,
      orElse: () => _deliverySteps.last,
    );
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: _buildStatusActionButton(currentStep.status),
    );
  }

  Widget _buildStatusActionButton(DeliveryStatus currentStatus) {
    switch (currentStatus) {
      case DeliveryStatus.enRouteToPickup:
        return _buildFullWidthButton(
          'Arrived at Pickup Location',
          Colors.blue,
          () => _updateDeliveryStatus(DeliveryStatus.arrivedAtPickup),
        );
      case DeliveryStatus.arrivedAtPickup:
        return _buildFullWidthButton(
          'Order Picked Up',
          Colors.green,
          () => _updateDeliveryStatus(DeliveryStatus.pickedUp),
        );
      case DeliveryStatus.pickedUp:
        return _buildFullWidthButton(
          'Start Delivery',
          AppColors.primary,
          () => _updateDeliveryStatus(DeliveryStatus.enRouteToDelivery),
        );
      case DeliveryStatus.enRouteToDelivery:
        return _buildFullWidthButton(
          'Arrived at Customer',
          Colors.orange,
          () => _updateDeliveryStatus(DeliveryStatus.arrivedAtDelivery),
        );
      case DeliveryStatus.arrivedAtDelivery:
        return _buildFullWidthButton(
          'Complete Delivery',
          Colors.green,
          _completeDelivery,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildFullWidthButton(String text, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isUpdatingStatus ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _isUpdatingStatus
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  IconData _getStatusIcon(DeliveryStatus status) {
    switch (status) {
      case DeliveryStatus.accepted:
        return Icons.check_circle;
      case DeliveryStatus.enRouteToPickup:
        return Icons.directions_car;
      case DeliveryStatus.arrivedAtPickup:
        return Icons.store;
      case DeliveryStatus.pickedUp:
        return Icons.shopping_bag;
      case DeliveryStatus.enRouteToDelivery:
        return Icons.local_shipping;
      case DeliveryStatus.arrivedAtDelivery:
        return Icons.home;
      case DeliveryStatus.delivered:
        return Icons.done_all;
      default:
        return Icons.radio_button_checked;
    }
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else {
      return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    }
  }
}

/// Delivery step model for progress tracking
class DeliveryStep {
  final DeliveryStatus status;
  final String title;
  final String subtitle;
  bool isCompleted;
  bool isCurrent;
  DateTime? timestamp;
  
  DeliveryStep({
    required this.status,
    required this.title,
    required this.subtitle,
    this.isCompleted = false,
    this.isCurrent = false,
    this.timestamp,
  });
}
