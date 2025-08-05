import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DriverRatingsScreen extends StatefulWidget {
  const DriverRatingsScreen({super.key});

  @override
  State<DriverRatingsScreen> createState() => _DriverRatingsScreenState();
}

class _DriverRatingsScreenState extends State<DriverRatingsScreen> {
  final List<Map<String, dynamic>> _ratingsHistory = [
    {
      'orderId': 'ORD001',
      'customerName': 'John Doe',
      'rating': 5.0,
      'comment': 'Excellent service! Very fast delivery and friendly driver.',
      'date': DateTime.now().subtract(const Duration(hours: 2)),
    },
    {
      'orderId': 'ORD002',
      'customerName': 'Jane Smith',
      'rating': 4.0,
      'comment': 'Good delivery, but could be faster.',
      'date': DateTime.now().subtract(const Duration(hours: 4)),
    },
    {
      'orderId': 'ORD003',
      'customerName': 'Mike Johnson',
      'rating': 5.0,
      'comment': 'Perfect! Driver was very professional and polite.',
      'date': DateTime.now().subtract(const Duration(hours: 6)),
    },
    {
      'orderId': 'ORD004',
      'customerName': 'Sarah Wilson',
      'rating': 4.5,
      'comment': 'Great service, meat was fresh and well-packaged.',
      'date': DateTime.now().subtract(const Duration(days: 1)),
    },
    {
      'orderId': 'ORD005',
      'customerName': 'David Brown',
      'rating': 5.0,
      'comment': 'Outstanding delivery! Will definitely order again.',
      'date': DateTime.now().subtract(const Duration(days: 1, hours: 3)),
    },
    {
      'orderId': 'ORD006',
      'customerName': 'Lisa Garcia',
      'rating': 3.5,
      'comment': 'Delivery was okay, but driver seemed rushed.',
      'date': DateTime.now().subtract(const Duration(days: 2)),
    },
    {
      'orderId': 'ORD007',
      'customerName': 'Tom Anderson',
      'rating': 5.0,
      'comment': 'Amazing service! Driver went above and beyond.',
      'date': DateTime.now().subtract(const Duration(days: 2, hours: 5)),
    },
  ];

  double get averageRating => _ratingsHistory.isEmpty 
      ? 0.0 
      : _ratingsHistory.fold(0.0, (sum, r) => sum + r['rating']) / _ratingsHistory.length;

  int get fiveStarCount => _ratingsHistory.where((r) => r['rating'] == 5.0).length;
  int get fourStarCount => _ratingsHistory.where((r) => r['rating'] >= 4.0 && r['rating'] < 5.0).length;
  int get threeStarCount => _ratingsHistory.where((r) => r['rating'] >= 3.0 && r['rating'] < 4.0).length;
  int get twoStarCount => _ratingsHistory.where((r) => r['rating'] >= 2.0 && r['rating'] < 3.0).length;
  int get oneStarCount => _ratingsHistory.where((r) => r['rating'] >= 1.0 && r['rating'] < 2.0).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9800),
        title: const Text(
          'Ratings & Reviews',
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
            // Rating Overview
            _buildRatingOverview(),
            
            const SizedBox(height: 24),
            
            // Rating Breakdown
            _buildRatingBreakdown(),
            
            const SizedBox(height: 24),
            
            // Reviews List
            _buildReviewsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingOverview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9800), Color(0xFFE65100)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9800).withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            children: [
              Text(
                averageRating.toStringAsFixed(1),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < averageRating.floor() ? Icons.star : Icons.star_border,
                    color: Colors.black,
                    size: 20,
                  );
                }),
              ),
              const SizedBox(height: 4),
              Text(
                '${_ratingsHistory.length} reviews',
                style: TextStyle(
                  color: Colors.black.withOpacity(0.7),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(width: 32),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your Rating',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You\'re doing great! Keep up the excellent service.',
                  style: TextStyle(
                    color: Colors.black.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingBreakdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Rating Breakdown',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _buildRatingBar(5, fiveStarCount),
        _buildRatingBar(4, fourStarCount),
        _buildRatingBar(3, threeStarCount),
        _buildRatingBar(2, twoStarCount),
        _buildRatingBar(1, oneStarCount),
      ],
    );
  }

  Widget _buildRatingBar(int stars, int count) {
    final percentage = _ratingsHistory.isEmpty ? 0.0 : count / _ratingsHistory.length;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            '$stars',
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.star, color: Color(0xFFFF9800), size: 16),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: percentage,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF9800), Color(0xFFE65100)],
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$count',
            style: TextStyle(color: Colors.grey[400], fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Reviews',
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
          itemCount: _ratingsHistory.length,
          itemBuilder: (context, index) {
            final review = _ratingsHistory[index];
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
                      CircleAvatar(
                        backgroundColor: const Color(0xFFFF9800),
                        child: Text(
                          review['customerName'][0],
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              review['customerName'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              review['orderId'],
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Text(
                                review['rating'].toString(),
                                style: const TextStyle(
                                  color: Color(0xFFFF9800),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.star, color: Color(0xFFFF9800), size: 16),
                            ],
                          ),
                          Text(
                            _formatDate(review['date']),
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
                  Text(
                    review['comment'],
                    style: TextStyle(
                      color: Colors.grey[300],
                      fontSize: 14,
                      height: 1.4,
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
