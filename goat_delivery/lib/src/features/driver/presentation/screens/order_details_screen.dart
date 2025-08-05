import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../orders/domain/entities/order.dart';

/// Order Details Screen for Drivers
/// 
/// Shows detailed information about an order including:
/// - Customer information and contact
/// - Delivery address with map
/// - Order items and special instructions
/// - Payment information
/// - Action buttons (Accept/Reject/Navigate)
class OrderDetailsScreen extends ConsumerStatefulWidget {
  final String orderId;
  
  const OrderDetailsScreen({
    super.key,
    required this.orderId,
  });

  @override
  ConsumerState<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends ConsumerState<OrderDetailsScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  
  Order? _order;
  bool _isLoading = true;
  bool _isAccepting = false;
  bool _isRejecting = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadOrderDetails();
    AppLogger.userAction('order_details_viewed', {'order_id': widget.orderId});
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _loadOrderDetails() async {
    try {
      // TODO: Load real order data from repository
      await Future.delayed(const Duration(milliseconds: 800));
      
      // Mock order data
      setState(() {
        _order = Order(
          id: widget.orderId,
          customerId: 'customer_123',
          customerName: 'Rajesh Kumar',
          customerPhone: '+91 98765 43210',
          status: OrderStatus.pending,
          items: [
            const OrderItem(
              productId: 'goat_001',
              productName: 'Fresh Goat Meat (Mutton)',
              productImage: 'https://example.com/goat.jpg',
              unitPrice: 650.0,
              quantity: 2.0,
              unit: 'kg',
              totalPrice: 1300.0,
              breed: 'Boer Goat',
              cutType: 'Mixed cuts',
            ),
            const OrderItem(
              productId: 'beef_001',
              productName: 'Premium Beef Steak',
              productImage: 'https://example.com/beef.jpg',
              unitPrice: 800.0,
              quantity: 1.0,
              unit: 'kg',
              totalPrice: 800.0,
              cutType: 'Ribeye',
            ),
          ],
          deliveryAddress: const DeliveryAddress(
            fullAddress: '123, MG Road, Koramangala',
            city: 'Bangalore',
            state: 'Karnataka',
            zipCode: '560034',
            latitude: 12.9352,
            longitude: 77.6245,
            landmark: 'Near Forum Mall',
            contactPerson: 'Rajesh Kumar',
            contactPhone: '+91 98765 43210',
          ),
          paymentInfo: const PaymentInfo(
            method: PaymentMethod.cashOnDelivery,
            status: PaymentStatus.pending,
            amount: 2150.0,
            currency: '₹',
          ),
          subtotal: 2100.0,
          deliveryFee: 50.0,
          tax: 0.0,
          total: 2150.0,
          currency: '₹',
          createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
          specialInstructions: 'Please call before delivery. Fresh meat preferred.',
        );
        _isLoading = false;
      });
      
      _slideController.forward();
      _fadeController.forward();
      
    } catch (e) {
      AppLogger.error('Failed to load order details', e.toString());
      setState(() => _isLoading = false);
    }
  }

  Future<void> _acceptOrder() async {
    if (_isAccepting || _order == null) return;
    
    setState(() => _isAccepting = true);
    
    try {
      // TODO: Call API to accept order
      await Future.delayed(const Duration(seconds: 2));
      
      AppLogger.userAction('order_accepted', {'order_id': widget.orderId});
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Order accepted successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        
        // Navigate to delivery screen
        context.go('/driver/delivery/${widget.orderId}');
      }
      
    } catch (e) {
      AppLogger.error('Failed to accept order', e.toString());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to accept order. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isAccepting = false);
      }
    }
  }

  Future<void> _rejectOrder() async {
    if (_isRejecting || _order == null) return;
    
    // Show rejection reason dialog
    final reason = await _showRejectDialog();
    if (reason == null) return;
    
    setState(() => _isRejecting = true);
    
    try {
      // TODO: Call API to reject order
      await Future.delayed(const Duration(seconds: 1));
      
      AppLogger.userAction('order_rejected', {
        'order_id': widget.orderId,
        'reason': reason,
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Order declined'),
            backgroundColor: Colors.orange,
          ),
        );
        
        context.pop();
      }
      
    } catch (e) {
      AppLogger.error('Failed to reject order', e.toString());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to decline order. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isRejecting = false);
      }
    }
  }

  Future<String?> _showRejectDialog() async {
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Decline Order'),
        content: const Text('Why are you declining this order?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop('Too far'),
            child: const Text('Too far'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop('Vehicle issue'),
            child: const Text('Vehicle issue'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop('Other'),
            child: const Text('Other'),
          ),
        ],
      ),
    );
  }

  Future<void> _callCustomer() async {
    if (_order?.customerPhone == null) return;

    // Show phone number for web (can't directly call)
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Customer Phone'),
        content: Text(_order!.customerPhone),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );

    AppLogger.userAction('customer_called', {'order_id': widget.orderId});
  }

  Future<void> _openMaps() async {
    if (_order?.deliveryAddress == null) return;

    final address = _order!.deliveryAddress;

    // Show address info for web
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delivery Address'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(address.fullAddress),
            const SizedBox(height: 8),
            Text('${address.city}, ${address.state} ${address.zipCode}'),
            if (address.landmark != null) ...[
              const SizedBox(height: 8),
              Text('Landmark: ${address.landmark}'),
            ],
            const SizedBox(height: 16),
            Text('Coordinates: ${address.latitude}, ${address.longitude}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );

    AppLogger.userAction('maps_opened', {'order_id': widget.orderId});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order #${widget.orderId.substring(0, 8)}'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          if (_order != null)
            IconButton(
              icon: const Icon(Icons.phone),
              onPressed: _callCustomer,
              tooltip: 'Call Customer',
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _order == null
              ? _buildErrorState()
              : _buildOrderContent(),
      bottomNavigationBar: _order != null ? _buildActionButtons() : null,
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          const Text(
            'Failed to load order details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text('Please check your connection and try again'),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _loadOrderDetails,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderContent() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildOrderHeader(),
              const SizedBox(height: 20),
              _buildCustomerInfo(),
              const SizedBox(height: 20),
              _buildDeliveryAddress(),
              const SizedBox(height: 20),
              _buildOrderItems(),
              const SizedBox(height: 20),
              _buildPaymentInfo(),
              if (_order!.specialInstructions != null) ...[
                const SizedBox(height: 20),
                _buildSpecialInstructions(),
              ],
              const SizedBox(height: 100), // Space for bottom buttons
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Order Total',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              Text(
                _order!.formattedTotal,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Delivery Fee: ${_order!.formattedDeliveryFee}',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              Text(
                'Distance: 2.5 km',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerInfo() {
    return _buildSection(
      title: 'Customer Information',
      icon: Icons.person,
      child: Column(
        children: [
          _buildInfoRow('Name', _order!.customerName),
          _buildInfoRow('Phone', _order!.customerPhone),
          _buildInfoRow('Order Time', _formatTime(_order!.createdAt)),
        ],
      ),
    );
  }

  Widget _buildDeliveryAddress() {
    final address = _order!.deliveryAddress;
    return _buildSection(
      title: 'Delivery Address',
      icon: Icons.location_on,
      child: Column(
        children: [
          _buildInfoRow('Address', address.fullAddress),
          _buildInfoRow('City', '${address.city}, ${address.state}'),
          _buildInfoRow('PIN Code', address.zipCode),
          if (address.landmark != null)
            _buildInfoRow('Landmark', address.landmark!),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _openMaps,
              icon: const Icon(Icons.navigation),
              label: const Text('Open in Maps'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItems() {
    return _buildSection(
      title: 'Order Items (${_order!.items.length})',
      icon: Icons.shopping_bag,
      child: Column(
        children: _order!.items.map((item) => _buildOrderItem(item)).toList(),
      ),
    );
  }

  Widget _buildOrderItem(OrderItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.restaurant,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                if (item.breed != null || item.cutType != null)
                  Text(
                    [item.breed, item.cutType].where((e) => e != null).join(' • '),
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                Text(
                  '${item.quantity} ${item.unit} × ₹${item.unitPrice}',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '₹${item.totalPrice}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentInfo() {
    final payment = _order!.paymentInfo;
    return _buildSection(
      title: 'Payment Information',
      icon: Icons.payment,
      child: Column(
        children: [
          _buildInfoRow('Method', payment.method.displayName),
          _buildInfoRow('Status', payment.status.name.toUpperCase()),
          _buildInfoRow('Amount', '₹${payment.amount}'),
        ],
      ),
    );
  }

  Widget _buildSpecialInstructions() {
    return _buildSection(
      title: 'Special Instructions',
      icon: Icons.note,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.orange.shade200),
        ),
        child: Text(
          _order!.specialInstructions!,
          style: TextStyle(
            color: Colors.orange.shade800,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
          Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ),
          const Text(': '),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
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
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: _isRejecting ? null : _rejectOrder,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isRejecting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Decline'),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _isAccepting ? null : _acceptOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isAccepting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Accept Order'),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}
