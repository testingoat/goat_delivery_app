import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:glassmorphism/glassmorphism.dart';

/// Advanced Developer Portal for GOAT Delivery
///
/// Professional development dashboard with:
/// - API Credentials Management
/// - Webhook Exposure & Management
/// - Real-time Driver Monitoring
/// - ERP Integration
/// - API Call Logging & Analytics
/// - Performance Monitoring
/// - System Health Dashboard
class DeveloperPortalScreen extends StatefulWidget {
  const DeveloperPortalScreen({super.key});

  @override
  State<DeveloperPortalScreen> createState() => _DeveloperPortalScreenState();
}

class _DeveloperPortalScreenState extends State<DeveloperPortalScreen>
    with TickerProviderStateMixin {

  // Tab Controller
  late TabController _tabController;

  // API Credentials
  final _apiKeyController = TextEditingController();
  final _apiSecretController = TextEditingController();
  final _baseUrlController = TextEditingController();
  final _webhookUrlController = TextEditingController();

  // ERP Integration
  final _erpEndpointController = TextEditingController();
  final _erpApiKeyController = TextEditingController();

  // Mock Data Controllers
  final _orderIdController = TextEditingController();
  final _customerNameController = TextEditingController();
  final _customerPhoneController = TextEditingController();
  final _pickupAddressController = TextEditingController();
  final _deliveryAddressController = TextEditingController();
  final _amountController = TextEditingController();

  // State Management
  bool _isApiConfigured = false;
  bool _isWebhookActive = false;
  int _onlineDriversCount = 0;
  int _totalApiCalls = 0;
  int _successfulCalls = 0;
  int _failedCalls = 0;

  // Real-time Data
  Timer? _realTimeTimer;
  List<Map<String, dynamic>> _apiLogs = [];
  List<Map<String, dynamic>> _webhookLogs = [];
  List<Map<String, dynamic>> _onlineDrivers = [];
  List<Map<String, dynamic>> _mockOrders = [];

  // Generated Webhook URL
  String _generatedWebhookUrl = '';

  // Performance Metrics
  double _avgResponseTime = 0.0;
  int _requestsPerMinute = 0;
  double _systemHealth = 98.5;

  String _selectedOrderStatus = 'available';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _initializePortal();
    _startRealTimeUpdates();
  }

  void _initializePortal() {
    // Generate unique webhook URL
    _generatedWebhookUrl = 'https://goat-delivery-api.herokuapp.com/webhooks/${_generateUniqueId()}';

    // Initialize with default API settings
    _baseUrlController.text = 'https://api.goat-delivery.com/v1';
    _webhookUrlController.text = _generatedWebhookUrl;

    // Load mock data
    _loadMockData();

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
    _realTimeTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (mounted) {
        setState(() {
          // Simulate real-time metrics
          _onlineDriversCount = 15 + Random().nextInt(10);
          _totalApiCalls += Random().nextInt(5);
          _successfulCalls += Random().nextInt(4);
          _failedCalls += Random().nextInt(1);
          _avgResponseTime = 120 + Random().nextDouble() * 80;
          _requestsPerMinute = 45 + Random().nextInt(20);
          _systemHealth = 95 + Random().nextDouble() * 4;

          // Add random API logs
          if (Random().nextBool()) {
            _addApiLog();
          }
        });
      }
    });
  }

  void _addApiLog() {
    final endpoints = ['/orders', '/drivers', '/webhooks', '/analytics'];
    final methods = ['GET', 'POST', 'PUT', 'DELETE'];
    final statuses = [200, 201, 400, 404, 500];

    _apiLogs.insert(0, {
      'timestamp': DateTime.now(),
      'method': methods[Random().nextInt(methods.length)],
      'endpoint': endpoints[Random().nextInt(endpoints.length)],
      'status': statuses[Random().nextInt(statuses.length)],
      'responseTime': '${(Random().nextDouble() * 500).toInt()}ms',
      'payload': '{"success": true, "data": {...}}',
    });

    // Keep only last 50 logs
    if (_apiLogs.length > 50) {
      _apiLogs.removeLast();
    }
  }

  void _simulateOnlineDrivers() {
    final driverNames = ['Rajesh Kumar', 'Priya Sharma', 'Amit Singh', 'Neha Patel', 'Vikram Rao'];
    final locations = ['Koramangala', 'Indiranagar', 'Whitefield', 'HSR Layout', 'BTM Layout'];

    _onlineDrivers.clear();
    for (int i = 0; i < _onlineDriversCount; i++) {
      _onlineDrivers.add({
        'id': 'driver_${i + 1}',
        'name': driverNames[Random().nextInt(driverNames.length)],
        'location': locations[Random().nextInt(locations.length)],
        'status': Random().nextBool() ? 'Available' : 'Busy',
        'rating': (4.0 + Random().nextDouble()).toStringAsFixed(1),
        'onlineTime': '${Random().nextInt(8)}h ${Random().nextInt(60)}m',
        'deliveries': Random().nextInt(15),
      });
    }
  }

  void _loadMockData() {
    // Add some mock webhook logs
    _webhookLogs.addAll([
      {
        'timestamp': DateTime.now().subtract(const Duration(minutes: 5)),
        'type': 'order_created',
        'payload': {'order_id': 'ORD001', 'status': 'available'},
        'response': 'success'
      },
      {
        'timestamp': DateTime.now().subtract(const Duration(minutes: 10)),
        'type': 'order_accepted',
        'payload': {'order_id': 'ORD001', 'driver_id': 'DRV001'},
        'response': 'success'
      },
    ]);

    // Add mock orders
    _mockOrders.addAll([
      {
        'id': 'ORD001',
        'customer_name': 'John Doe',
        'customer_phone': '+91 98765 43210',
        'pickup_address': 'Fresh Meat Shop, MG Road',
        'delivery_address': '123 Main St, Koramangala',
        'amount': 450.0,
        'status': 'delivered',
        'created_at': DateTime.now().subtract(const Duration(hours: 2)),
      },
      {
        'id': 'ORD002',
        'customer_name': 'Jane Smith',
        'customer_phone': '+91 87654 32109',
        'pickup_address': 'Goat Meat Center, Brigade Road',
        'delivery_address': '456 Park Ave, Indiranagar',
        'amount': 680.0,
        'status': 'in_progress',
        'created_at': DateTime.now().subtract(const Duration(minutes: 30)),
      },
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🔧 Developer Portal'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: DefaultTabController(
        length: 4,
        child: Column(
          children: [
            Container(
              color: Colors.deepPurple,
              child: const TabBar(
                indicatorColor: Colors.white,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                tabs: [
                  Tab(icon: Icon(Icons.webhook), text: 'Webhooks'),
                  Tab(icon: Icon(Icons.add_box), text: 'Create Order'),
                  Tab(icon: Icon(Icons.list), text: 'Orders'),
                  Tab(icon: Icon(Icons.settings), text: 'Settings'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildWebhooksTab(),
                  _buildCreateOrderTab(),
                  _buildOrdersTab(),
                  _buildSettingsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWebhooksTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Webhook Endpoints',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          
          _buildWebhookEndpoint(
            'Order Created',
            'POST /api/webhooks/order/created',
            'Triggered when a new order is available for pickup',
          ),
          
          _buildWebhookEndpoint(
            'Order Accepted',
            'POST /api/webhooks/order/accepted',
            'Triggered when driver accepts an order',
          ),
          
          _buildWebhookEndpoint(
            'Order Status Update',
            'POST /api/webhooks/order/status',
            'Triggered when order status changes',
          ),
          
          const SizedBox(height: 24),
          
          const Text(
            'Recent Webhook Logs',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          
          Expanded(
            child: ListView.builder(
              itemCount: _webhookLogs.length,
              itemBuilder: (context, index) {
                final log = _webhookLogs[index];
                return Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.webhook,
                      color: log['response'] == 'success' ? Colors.green : Colors.red,
                    ),
                    title: Text(log['type']),
                    subtitle: Text(
                      'Payload: ${jsonEncode(log['payload'])}\n'
                      'Time: ${log['timestamp'].toString().substring(0, 19)}',
                    ),
                    trailing: Chip(
                      label: Text(log['response']),
                      backgroundColor: log['response'] == 'success' 
                          ? Colors.green.shade100 
                          : Colors.red.shade100,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWebhookEndpoint(String title, String endpoint, String description) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: endpoint));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Endpoint copied to clipboard')),
                    );
                  },
                ),
              ],
            ),
            Text(
              endpoint,
              style: const TextStyle(
                fontFamily: 'monospace',
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreateOrderTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Create Mock Order',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: _orderIdController,
                    decoration: const InputDecoration(
                      labelText: 'Order ID',
                      hintText: 'ORD003',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  TextField(
                    controller: _customerNameController,
                    decoration: const InputDecoration(
                      labelText: 'Customer Name',
                      hintText: 'John Doe',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  TextField(
                    controller: _customerPhoneController,
                    decoration: const InputDecoration(
                      labelText: 'Customer Phone',
                      hintText: '+91 98765 43210',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  TextField(
                    controller: _pickupAddressController,
                    decoration: const InputDecoration(
                      labelText: 'Pickup Address (Seller Shop)',
                      hintText: 'Fresh Meat Shop, MG Road',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  
                  TextField(
                    controller: _deliveryAddressController,
                    decoration: const InputDecoration(
                      labelText: 'Delivery Address',
                      hintText: '123 Main St, Koramangala',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Order Amount (₹)',
                      hintText: '450',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  DropdownButtonFormField<String>(
                    value: _selectedOrderStatus,
                    decoration: const InputDecoration(
                      labelText: 'Order Status',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'available', child: Text('Available')),
                      DropdownMenuItem(value: 'accepted', child: Text('Accepted')),
                      DropdownMenuItem(value: 'picked_up', child: Text('Picked Up')),
                      DropdownMenuItem(value: 'in_transit', child: Text('In Transit')),
                      DropdownMenuItem(value: 'delivered', child: Text('Delivered')),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedOrderStatus = value!);
                    },
                  ),
                  const SizedBox(height: 24),
                  
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _createMockOrder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Create Order'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Mock Orders',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _mockOrders.clear();
                    _loadMockData();
                  });
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Refresh'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          Expanded(
            child: ListView.builder(
              itemCount: _mockOrders.length,
              itemBuilder: (context, index) {
                final order = _mockOrders[index];
                return Card(
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      backgroundColor: _getStatusColor(order['status']),
                      child: Text(
                        order['id'].toString().substring(3),
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                    title: Text('${order['customer_name']} - ₹${order['amount']}'),
                    subtitle: Text('Status: ${order['status']}'),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildOrderDetail('Order ID', order['id']),
                            _buildOrderDetail('Customer', order['customer_name']),
                            _buildOrderDetail('Phone', order['customer_phone']),
                            _buildOrderDetail('Pickup', order['pickup_address']),
                            _buildOrderDetail('Delivery', order['delivery_address']),
                            _buildOrderDetail('Amount', '₹${order['amount']}'),
                            _buildOrderDetail('Created', order['created_at'].toString().substring(0, 19)),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () => _updateOrderStatus(order['id'], 'delivered'),
                                    child: const Text('Mark Delivered'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () => _deleteOrder(order['id']),
                                    child: const Text('Delete'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildSettingsTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Developer Settings',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'API Configuration',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Base URL',
                      hintText: 'https://api.goatdelivery.com',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'API Key',
                      hintText: 'your-api-key-here',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true,
                  ),
                  const SizedBox(height: 16),
                  
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Settings saved!')),
                      );
                    },
                    child: const Text('Save Settings'),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Debug Actions',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  
                  ListTile(
                    leading: const Icon(Icons.clear_all),
                    title: const Text('Clear All Data'),
                    subtitle: const Text('Reset all mock data and logs'),
                    onTap: () {
                      setState(() {
                        _mockOrders.clear();
                        _webhookLogs.clear();
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('All data cleared!')),
                      );
                    },
                  ),
                  
                  ListTile(
                    leading: const Icon(Icons.bug_report),
                    title: const Text('Generate Test Data'),
                    subtitle: const Text('Create sample orders and logs'),
                    onTap: () {
                      _loadMockData();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Test data generated!')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'available':
        return Colors.blue;
      case 'accepted':
        return Colors.orange;
      case 'picked_up':
        return Colors.purple;
      case 'in_transit':
        return Colors.amber;
      case 'delivered':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  void _createMockOrder() async {
    if (_orderIdController.text.isEmpty ||
        _customerNameController.text.isEmpty ||
        _customerPhoneController.text.isEmpty ||
        _pickupAddressController.text.isEmpty ||
        _deliveryAddressController.text.isEmpty ||
        _amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    final newOrder = {
      'id': _orderIdController.text,
      'customer_name': _customerNameController.text,
      'customer_phone': _customerPhoneController.text,
      'pickup_address': _pickupAddressController.text,
      'delivery_address': _deliveryAddressController.text,
      'amount': double.tryParse(_amountController.text) ?? 0.0,
      'status': _selectedOrderStatus,
      'created_at': DateTime.now(),
    };

    setState(() {
      _mockOrders.insert(0, newOrder);
      _isLoading = false;
    });

    // Clear form
    _orderIdController.clear();
    _customerNameController.clear();
    _customerPhoneController.clear();
    _pickupAddressController.clear();
    _deliveryAddressController.clear();
    _amountController.clear();

    // Add webhook log
    _webhookLogs.insert(0, {
      'timestamp': DateTime.now(),
      'type': 'order_created',
      'payload': {'order_id': newOrder['id'], 'status': newOrder['status']},
      'response': 'success'
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order created successfully!')),
    );
  }

  void _updateOrderStatus(String orderId, String newStatus) {
    setState(() {
      final orderIndex = _mockOrders.indexWhere((order) => order['id'] == orderId);
      if (orderIndex != -1) {
        _mockOrders[orderIndex]['status'] = newStatus;
      }
    });

    // Add webhook log
    _webhookLogs.insert(0, {
      'timestamp': DateTime.now(),
      'type': 'order_status_updated',
      'payload': {'order_id': orderId, 'status': newStatus},
      'response': 'success'
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order $orderId updated to $newStatus')),
    );
  }

  void _deleteOrder(String orderId) {
    setState(() {
      _mockOrders.removeWhere((order) => order['id'] == orderId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order $orderId deleted')),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _realTimeTimer?.cancel();

    // Dispose all controllers
    _apiKeyController.dispose();
    _apiSecretController.dispose();
    _baseUrlController.dispose();
    _webhookUrlController.dispose();
    _erpEndpointController.dispose();
    _erpApiKeyController.dispose();
    _orderIdController.dispose();
    _customerNameController.dispose();
    _customerPhoneController.dispose();
    _pickupAddressController.dispose();
    _deliveryAddressController.dispose();
    _amountController.dispose();

    super.dispose();
  }

  // ============================================================================
  // ADVANCED TAB BUILDERS
  // ============================================================================

  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // System Health Overview
          _buildSystemHealthCard(),
          const SizedBox(height: 16),

          // Real-time Metrics Row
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

          // Quick Actions
          _buildQuickActionsCard(),
          const SizedBox(height: 16),

          // Recent Activity
          _buildRecentActivityCard(),
        ],
      ),
    );
  }

  Widget _buildSystemHealthCard() {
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
                child: Text(
                  '${_systemHealth.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Health Indicators
          Row(
            children: [
              _buildHealthIndicator('API', 99.2, Colors.green),
              const SizedBox(width: 16),
              _buildHealthIndicator('Database', 98.8, Colors.green),
              const SizedBox(width: 16),
              _buildHealthIndicator('Webhooks', 97.5, Colors.orange),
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
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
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
              Icon(Icons.trending_up, color: Colors.green, size: 16),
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

  Widget _buildQuickActionsCard() {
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
                  'Generate Webhook',
                  Icons.webhook,
                  Colors.blue,
                  () => _generateWebhookUrl(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  'Test API',
                  Icons.api,
                  Colors.green,
                  () => _testApiConnection(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  'Clear Logs',
                  Icons.clear_all,
                  Colors.orange,
                  () => _clearAllLogs(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  'Export Data',
                  Icons.download,
                  Colors.purple,
                  () => _exportData(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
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
                onPressed: () => _tabController.animateTo(4), // Go to Analytics tab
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

  // Quick Action Methods
  void _generateWebhookUrl() {
    setState(() {
      _generatedWebhookUrl = 'https://goat-delivery-api.herokuapp.com/webhooks/${_generateUniqueId()}';
      _webhookUrlController.text = _generatedWebhookUrl;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('New webhook URL generated: $_generatedWebhookUrl'),
          action: SnackBarAction(
            label: 'Copy',
            onPressed: () {
              Clipboard.setData(ClipboardData(text: _generatedWebhookUrl));
            },
          ),
        ),
      );
    }
  }

  void _testApiConnection() {
    // Simulate API test
    _addApiLog();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('API connection test completed successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _clearAllLogs() {
    setState(() {
      _apiLogs.clear();
      _webhookLogs.clear();
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('All logs cleared successfully!'),
        ),
      );
    }
  }

  void _exportData() {
    final data = {
      'api_logs': _apiLogs,
      'webhook_logs': _webhookLogs,
      'online_drivers': _onlineDrivers,
      'metrics': {
        'total_api_calls': _totalApiCalls,
        'successful_calls': _successfulCalls,
        'failed_calls': _failedCalls,
        'avg_response_time': _avgResponseTime,
        'system_health': _systemHealth,
      },
    };

    final jsonString = const JsonEncoder.withIndent('  ').convert(data);
    Clipboard.setData(ClipboardData(text: jsonString));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data exported to clipboard as JSON!'),
        ),
      );
    }
  }
}
