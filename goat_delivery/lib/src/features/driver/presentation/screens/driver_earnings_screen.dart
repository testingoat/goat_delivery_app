import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DriverEarningsScreen extends StatefulWidget {
  const DriverEarningsScreen({super.key});

  @override
  State<DriverEarningsScreen> createState() => _DriverEarningsScreenState();
}

class _DriverEarningsScreenState extends State<DriverEarningsScreen> {
  final List<Map<String, dynamic>> _earningsHistory = [
    {
      'orderId': 'ORD001',
      'amount': 120.0,
      'date': DateTime.now().subtract(const Duration(hours: 2)),
      'distance': 3.2,
      'customerName': 'John Doe',
    },
    {
      'orderId': 'ORD002',
      'amount': 85.0,
      'date': DateTime.now().subtract(const Duration(hours: 4)),
      'distance': 2.1,
      'customerName': 'Jane Smith',
    },
    {
      'orderId': 'ORD003',
      'amount': 150.0,
      'date': DateTime.now().subtract(const Duration(hours: 6)),
      'distance': 4.5,
      'customerName': 'Mike Johnson',
    },
    {
      'orderId': 'ORD004',
      'amount': 95.0,
      'date': DateTime.now().subtract(const Duration(days: 1)),
      'distance': 2.8,
      'customerName': 'Sarah Wilson',
    },
    {
      'orderId': 'ORD005',
      'amount': 200.0,
      'date': DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      'distance': 6.1,
      'customerName': 'David Brown',
    },
  ];

  double get todayEarnings => _earningsHistory
      .where((e) => _isToday(e['date']))
      .fold(0.0, (sum, e) => sum + e['amount']);

  double get weekEarnings => _earningsHistory
      .where((e) => _isThisWeek(e['date']))
      .fold(0.0, (sum, e) => sum + e['amount']);

  double get monthEarnings => _earningsHistory
      .fold(0.0, (sum, e) => sum + e['amount']);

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
          'Earnings',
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
            // Summary Cards
            _buildSummarySection(),
            
            const SizedBox(height: 24),
            
            // Earnings History
            _buildEarningsHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummarySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Earnings Summary',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildSummaryCard('Today', '₹${todayEarnings.toInt()}')),
            const SizedBox(width: 12),
            Expanded(child: _buildSummaryCard('This Week', '₹${weekEarnings.toInt()}')),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildSummaryCard('This Month', '₹${monthEarnings.toInt()}')),
            const SizedBox(width: 12),
            Expanded(child: _buildSummaryCard('Avg/Order', '₹${(monthEarnings / _earningsHistory.length).toInt()}')),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String amount) {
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
          Text(
            title,
            style: TextStyle(
              color: Colors.black.withOpacity(0.7),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            amount,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEarningsHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Earnings',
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
          itemCount: _earningsHistory.length,
          itemBuilder: (context, index) {
            final earning = _earningsHistory[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFF9800).withOpacity(0.3)),
              ),
              child: Row(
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
                    child: const Icon(Icons.attach_money, color: Colors.black),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          earning['orderId'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          earning['customerName'],
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          '${earning['distance']} km',
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '₹${earning['amount'].toInt()}',
                        style: const TextStyle(
                          color: Color(0xFFFF9800),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _formatDate(earning['date']),
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 12,
                        ),
                      ),
                    ],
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
