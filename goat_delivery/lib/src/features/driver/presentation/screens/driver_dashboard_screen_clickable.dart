import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'dart:async';

class DriverDashboardScreen extends StatefulWidget {
  const DriverDashboardScreen({super.key});

  @override
  State<DriverDashboardScreen> createState() => _DriverDashboardScreenState();
}

class _DriverDashboardScreenState extends State<DriverDashboardScreen> {
  bool _isOnline = false;
  Duration _totalOnlineTime = Duration.zero;
  Timer? _onlineTimer;
  DateTime? _onlineStartTime;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _onlineTimer?.cancel();
    super.dispose();
  }

  void _toggleOnlineStatus() {
    setState(() {
      _isOnline = !_isOnline;
      if (_isOnline) {
        _startOnlineTimer();
      } else {
        _stopOnlineTimer();
      }
    });
  }

  void _startOnlineTimer() {
    _onlineStartTime = DateTime.now();
    _onlineTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _totalOnlineTime = DateTime.now().difference(_onlineStartTime!);
        });
      }
    });
  }

  void _stopOnlineTimer() {
    _onlineTimer?.cancel();
    _onlineTimer = null;
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String hours = twoDigits(duration.inHours);
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    return "${hours}h ${minutes}m";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9800),
        title: const Text(
          'GOAT DELIVERY',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          // Location Enable Button
          Container(
            margin: const EdgeInsets.only(right: 8),
            child: TextButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Location enabled!'),
                    backgroundColor: Color(0xFFFF9800),
                  ),
                );
              },
              icon: const Icon(Icons.location_on, color: Colors.black, size: 18),
              label: const Text('Enable', style: TextStyle(color: Colors.black, fontSize: 12)),
              style: TextButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person, color: Colors.black),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.grey[900],
                builder: (context) => Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.person, color: Color(0xFFFF9800)),
                        title: const Text('Profile', style: TextStyle(color: Colors.white)),
                        onTap: () => Navigator.pop(context),
                      ),
                      ListTile(
                        leading: const Icon(Icons.settings, color: Color(0xFFFF9800)),
                        title: const Text('Settings', style: TextStyle(color: Colors.white)),
                        onTap: () => Navigator.pop(context),
                      ),
                      ListTile(
                        leading: const Icon(Icons.developer_mode, color: Color(0xFFFF9800)),
                        title: const Text('Developer Portal', style: TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          context.push('/developer/login');
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.logout, color: Color(0xFFFF9800)),
                        title: const Text('Logout', style: TextStyle(color: Colors.white)),
                        onTap: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Online Status Card
            _buildOnlineStatusCard(),
            
            const SizedBox(height: 16),
            
            // Stats Section
            _buildStatsSection(),
            
            const SizedBox(height: 16),
            
            // Orders Section
            _buildOrdersSection(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFFFF9800),
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'Earnings'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildOnlineStatusCard() {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Opening Online Status Settings...')),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _isOnline
                ? [const Color(0xFFFF9800), const Color(0xFFE65100)]
                : [const Color(0xFF616161), const Color(0xFF424242)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: (_isOnline ? const Color(0xFFFF9800) : const Color(0xFF616161)).withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _isOnline ? Icons.flash_on : Icons.flash_off,
                color: Colors.white,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _isOnline ? 'YOU\'RE ONLINE' : 'YOU\'RE OFFLINE',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _isOnline ? 'Ready to accept orders!' : 'Go online to start earning',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                  if (_isOnline && _totalOnlineTime.inSeconds > 0)
                    Text(
                      'Online: ${_formatDuration(_totalOnlineTime)}',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ),
            Switch(
              value: _isOnline,
              onChanged: (value) => _toggleOnlineStatus(),
              activeColor: Colors.white,
              activeTrackColor: Colors.white.withOpacity(0.3),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.white.withOpacity(0.3),
            ),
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
          'Today\'s Summary',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildStatCard('₹1,240', 'Earnings', Icons.attach_money, () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening Earnings Details...')),
              );
            })),
            const SizedBox(width: 12),
            Expanded(child: _buildStatCard('8', 'Deliveries', Icons.local_shipping, () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening Delivery History...')),
              );
            })),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildStatCard('4.8', 'Rating', Icons.star, () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening Ratings & Reviews...')),
              );
            })),
            const SizedBox(width: 12),
            Expanded(child: _buildStatCard('6h 24m', 'Online Time', Icons.access_time, () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening Time Tracking...')),
              );
            })),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: Colors.black.withOpacity(0.7),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersSection() {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Opening Orders List...')),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(
              Icons.delivery_dining,
              color: Colors.grey[600],
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              _isOnline ? 'No Orders Available' : 'Go Online to See Orders',
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _isOnline 
                  ? 'New orders will appear here when available'
                  : 'Turn on your availability to start receiving delivery orders',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
