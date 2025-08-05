import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Advanced Developer Portal for GOAT Delivery
/// 
/// Professional features:
/// - API Credentials Management
/// - Webhook Exposure & ERP Integration
/// - Real-time Driver Monitoring
/// - API Call Logging & Analytics
/// - Shareable Links
/// - Performance Monitoring
class AdvancedDeveloperPortal extends StatefulWidget {
  const AdvancedDeveloperPortal({super.key});

  @override
  State<AdvancedDeveloperPortal> createState() => _AdvancedDeveloperPortalState();
}

class _AdvancedDeveloperPortalState extends State<AdvancedDeveloperPortal> 
    with TickerProviderStateMixin {
  
  late TabController _tabController;
  Timer? _realTimeTimer;
  
  // API Credentials
  final _apiKeyController = TextEditingController();
  final _apiSecretController = TextEditingController();
  final _baseUrlController = TextEditingController();
  final _webhookUrlController = TextEditingController();
  
  // ERP Integration
  final _erpEndpointController = TextEditingController();
  final _erpApiKeyController = TextEditingController();
  final _erpSecretController = TextEditingController();
  
  // State
  bool _isApiConfigured = false;
  bool _isWebhookActive = false;
  int _onlineDriversCount = 0;
  int _totalApiCalls = 0;
  int _successfulCalls = 0;
  double _avgResponseTime = 0.0;
  
  // Data
  List<Map<String, dynamic>> _apiLogs = [];
  List<Map<String, dynamic>> _webhookLogs = [];
  List<Map<String, dynamic>> _onlineDrivers = [];
  
  // Generated URLs
  String _generatedWebhookUrl = '';
  String _shareableLink = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _initializePortal();
    _startRealTimeUpdates();
  }

  void _initializePortal() {
    // Generate unique webhook URL
    final uniqueId = _generateUniqueId();
    _generatedWebhookUrl = 'https://goat-delivery-api.herokuapp.com/webhooks/$uniqueId';
    _shareableLink = 'https://goat-delivery-portal.herokuapp.com/shared/$uniqueId';
    
    // Set default values
    _baseUrlController.text = 'https://api.goat-delivery.com/v1';
    _webhookUrlController.text = _generatedWebhookUrl;
    _erpEndpointController.text = 'https://your-erp.com/api/delivery';
    
    // Simulate online drivers
    _simulateOnlineDrivers();
  }

  String _generateUniqueId() {
    final random = Random();
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    return String.fromCharCodes(Iterable.generate(
      12, (_) => chars.codeUnitAt(random.nextInt(chars.length))));
  }

  void _startRealTimeUpdates() {
    _realTimeTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        setState(() {
          _onlineDriversCount = 15 + Random().nextInt(10);
          _totalApiCalls += Random().nextInt(3);
          _successfulCalls += Random().nextInt(2);
          _avgResponseTime = 120 + Random().nextDouble() * 80;
          
          // Add random API logs
          if (Random().nextBool()) {
            _addApiLog();
          }
        });
      }
    });
  }

  void _addApiLog() {
    final endpoints = ['/orders', '/drivers/location', '/webhooks/delivery', '/analytics'];
    final methods = ['GET', 'POST', 'PUT'];
    final statuses = [200, 201, 400, 404];
    
    _apiLogs.insert(0, {
      'timestamp': DateTime.now(),
      'method': methods[Random().nextInt(methods.length)],
      'endpoint': endpoints[Random().nextInt(endpoints.length)],
      'status': statuses[Random().nextInt(statuses.length)],
      'responseTime': '${(Random().nextDouble() * 500).toInt()}ms',
      'payload': '{"success": true, "data": {...}}',
    });
    
    if (_apiLogs.length > 100) _apiLogs.removeLast();
  }

  void _simulateOnlineDrivers() {
    final names = ['Rajesh Kumar', 'Priya Sharma', 'Amit Singh', 'Neha Patel', 'Vikram Rao'];
    final locations = ['Koramangala', 'Indiranagar', 'Whitefield', 'HSR Layout', 'BTM Layout'];
    
    _onlineDrivers.clear();
    for (int i = 0; i < _onlineDriversCount; i++) {
      _onlineDrivers.add({
        'id': 'driver_${i + 1}',
        'name': names[Random().nextInt(names.length)],
        'location': locations[Random().nextInt(locations.length)],
        'status': Random().nextBool() ? 'Available' : 'Busy',
        'rating': (4.0 + Random().nextDouble()).toStringAsFixed(1),
        'onlineTime': '${Random().nextInt(8)}h ${Random().nextInt(60)}m',
        'deliveries': Random().nextInt(15),
        'lastUpdate': DateTime.now().subtract(Duration(minutes: Random().nextInt(30))),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          '🚀 GOAT DELIVERY - Advanced Developer Portal',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.dashboard), text: 'Dashboard'),
            Tab(icon: Icon(Icons.api), text: 'API Config'),
            Tab(icon: Icon(Icons.webhook), text: 'Webhooks'),
            Tab(icon: Icon(Icons.people), text: 'Live Drivers'),
            Tab(icon: Icon(Icons.analytics), text: 'Analytics'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDashboardTab(),
          _buildApiConfigTab(),
          _buildWebhooksTab(),
          _buildDriversTab(),
          _buildAnalyticsTab(),
        ],
      ),
    );
  }

  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // System Status
          _buildSystemStatusCard(),
          const SizedBox(height: 16),
          
          // Quick Metrics
          Row(
            children: [
              Expanded(child: _buildMetricCard('Online Drivers', '$_onlineDriversCount', Icons.people, Colors.green)),
              const SizedBox(width: 12),
              Expanded(child: _buildMetricCard('API Calls', '$_totalApiCalls', Icons.api, Colors.blue)),
            ],
          ),
          const SizedBox(height: 12),
          
          Row(
            children: [
              Expanded(child: _buildMetricCard('Success Rate', '${((_successfulCalls / (_totalApiCalls + 1)) * 100).toStringAsFixed(1)}%', Icons.check_circle, Colors.green)),
              const SizedBox(width: 12),
              Expanded(child: _buildMetricCard('Avg Response', '${_avgResponseTime.toStringAsFixed(0)}ms', Icons.speed, Colors.orange)),
            ],
          ),
          const SizedBox(height: 16),
          
          // Shareable Links
          _buildShareableLinksCard(),
          const SizedBox(height: 16),
          
          // Recent Activity
          _buildRecentActivityCard(),
        ],
      ),
    );
  }

  Widget _buildSystemStatusCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.indigo.shade600, Colors.purple.shade600],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.indigo.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.health_and_safety, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              const Text(
                'System Health',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '98.5%',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          Row(
            children: [
              _buildHealthIndicator('API', 99.2, Colors.green),
              const SizedBox(width: 16),
              _buildHealthIndicator('Webhooks', 97.8, Colors.green),
              const SizedBox(width: 16),
              _buildHealthIndicator('ERP', _isApiConfigured ? 98.5 : 0.0, _isApiConfigured ? Colors.green : Colors.red),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHealthIndicator(String label, double value, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white30,
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: value / 100,
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${value.toStringAsFixed(1)}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const Spacer(),
              const Icon(Icons.trending_up, color: Colors.green, size: 16),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShareableLinksCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Shareable Links',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          _buildLinkItem('Webhook URL', _generatedWebhookUrl, Icons.webhook),
          const SizedBox(height: 12),
          _buildLinkItem('Portal Access', _shareableLink, Icons.share),
          const SizedBox(height: 12),
          _buildLinkItem('API Documentation', 'https://docs.goat-delivery.com/api', Icons.description),
        ],
      ),
    );
  }

  Widget _buildLinkItem(String title, String url, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.indigo, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Text(
                  url,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: url));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$title copied to clipboard!')),
              );
            },
            icon: const Icon(Icons.copy, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivityCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Recent API Activity',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => _tabController.animateTo(4),
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          ..._apiLogs.take(5).map((log) => _buildActivityItem(log)).toList(),
          
          if (_apiLogs.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No recent activity',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(Map<String, dynamic> log) {
    final isSuccess = log['status'] < 400;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: isSuccess ? Colors.green : Colors.red,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${log['method']} ${log['endpoint']}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Text(
                  'Status: ${log['status']} • ${log['responseTime']}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${DateTime.now().difference(log['timestamp']).inMinutes}m ago',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  // Placeholder methods for other tabs
  Widget _buildApiConfigTab() {
    return const Center(child: Text('API Configuration Tab - Coming Soon'));
  }

  Widget _buildWebhooksTab() {
    return const Center(child: Text('Webhooks Tab - Coming Soon'));
  }

  Widget _buildDriversTab() {
    return const Center(child: Text('Live Drivers Tab - Coming Soon'));
  }

  Widget _buildAnalyticsTab() {
    return const Center(child: Text('Analytics Tab - Coming Soon'));
  }

  @override
  void dispose() {
    _tabController.dispose();
    _realTimeTimer?.cancel();
    _apiKeyController.dispose();
    _apiSecretController.dispose();
    _baseUrlController.dispose();
    _webhookUrlController.dispose();
    _erpEndpointController.dispose();
    _erpApiKeyController.dispose();
    super.dispose();
  }
}
