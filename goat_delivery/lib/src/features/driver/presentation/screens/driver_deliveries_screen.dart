import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DriverDeliveriesScreen extends StatefulWidget {
  const DriverDeliveriesScreen({super.key});

  @override
  State<DriverDeliveriesScreen> createState() => _DriverDeliveriesScreenState();
}

class _DriverDeliveriesScreenState extends State<DriverDeliveriesScreen> {
  final List<Map<String, dynamic>> _deliveryHistory = [
    {
      'orderId': 'ORD001',
      'customerName': 'John Doe',
      'address': '123 Main St, Downtown',
      'status': 'Delivered',
      'deliveryTime': DateTime.now().subtract(const Duration(hours: 2)),
      'distance': 3.2,
      'earnings': 120.0,
      'items': ['Fresh Chicken - 1kg', 'Mutton - 500g'],
    },
    {
      'orderId': 'ORD002',
      'customerName': 'Jane Smith',
      'address': '456 Oak Ave, Uptown',
      'status': 'Delivered',
      'deliveryTime': DateTime.now().subtract(const Duration(hours: 4)),
      'distance': 2.1,
      'earnings': 85.0,
      'items': ['Beef - 750g'],
    },
    {
      'orderId': 'ORD003',
      'customerName': 'Mike Johnson',
      'address': '789 Pine Rd, Suburbs',
      'status': 'Delivered',
      'deliveryTime': DateTime.now().subtract(const Duration(hours: 6)),
      'distance': 4.5,
      'earnings': 150.0,
      'items': ['Lamb - 1kg', 'Chicken Wings - 500g', 'Sausages - 300g'],
    },
    {
      'orderId': 'ORD004',
      'customerName': 'Sarah Wilson',
      'address': '321 Elm St, City Center',
      'status': 'Delivered',
      'deliveryTime': DateTime.now().subtract(const Duration(days: 1)),
      'distance': 2.8,
      'earnings': 95.0,
      'items': ['Pork - 600g'],
    },
    {
      'orderId': 'ORD005',
      'customerName': 'David Brown',
      'address': '654 Maple Dr, Eastside',
      'status': 'Delivered',
      'deliveryTime': DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      'distance': 6.1,
      'earnings': 200.0,
      'items': ['Premium Beef - 1.5kg', 'Chicken Breast - 1kg'],
    },
  ];

  int get todayDeliveries => _deliveryHistory
      .where((d) => _isToday(d['deliveryTime']))
      .length;

  int get weekDeliveries => _deliveryHistory
      .where((d) => _isThisWeek(d['deliveryTime']))
      .length;

  double get totalDistance => _deliveryHistory
      .fold(0.0, (sum, d) => sum + d['distance']);

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  bool _isThisWeek(DateTime date) {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    return date.isAfter(weekStart.subtract(const Duration(days: 1)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9800),
        title: const Text(
          'Delivery History',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Section
            _buildStatsSection(),
            
            const SizedBox(height: 24),
            
            // Delivery History
            _buildDeliveryHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Delivery Stats',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildStatCard('Today', '$todayDeliveries', Icons.today)),
            const SizedBox(width: 12),
            Expanded(child: _buildStatCard('This Week', '$weekDeliveries', Icons.date_range)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildStatCard('Total', '${_deliveryHistory.length}', Icons.local_shipping)),
            const SizedBox(width: 12),
            Expanded(child: _buildStatCard('Distance', '${totalDistance.toStringAsFixed(1)} km', Icons.route)),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9800), Color(0xFFE65100)],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9800).withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.black, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: Colors.black.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Deliveries',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _deliveryHistory.length,
          itemBuilder: (context, index) {
            final delivery = _deliveryHistory[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFF9800).withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF9800), Color(0xFFE65100)],
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const Icon(Icons.check_circle, color: Colors.black),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              delivery['orderId'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              delivery['customerName'],
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '₹${delivery['earnings'].toInt()}',
                            style: const TextStyle(
                              color: Color(0xFFFF9800),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _formatDate(delivery['deliveryTime']),
                            style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.grey[500], size: 16),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          delivery['address'],
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 13,
                          ),
                        ),
                      ),
                      Text(
                        '${delivery['distance']} km',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Items: ${delivery['items'].join(', ')}',
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
