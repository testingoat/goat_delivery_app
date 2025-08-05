import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_logger.dart';

/// Driver Profile Screen showing all registration details
/// 
/// Features:
/// - Personal information
/// - Bank details
/// - Address information
/// - Account settings
/// - Logout functionality
class DriverProfileScreen extends ConsumerStatefulWidget {
  const DriverProfileScreen({super.key});

  @override
  ConsumerState<DriverProfileScreen> createState() => _DriverProfileScreenState();
}

class _DriverProfileScreenState extends ConsumerState<DriverProfileScreen> {
  // Mock driver data - in real app, this would come from state management
  final Map<String, dynamic> _driverData = {
    'name': 'Rajesh Kumar',
    'email': 'rajesh.kumar@gmail.com',
    'phone': '+91 98765 43210',
    'address': '123 MG Road, Koramangala, Bangalore, Karnataka 560034',
    'aadhar': '1234 5678 9012',
    'bankName': 'State Bank of India',
    'ifsc': 'SBIN0001234',
    'accountNumber': '1234567890123456',
    'branch': 'Koramangala Branch',
    'upiId': 'rajesh@paytm',
    'joinDate': '15 Jan 2024',
    'totalDeliveries': 156,
    'rating': 4.8,
    'totalEarnings': 12450.0,
  };

  @override
  void initState() {
    super.initState();
    AppLogger.userAction('driver_profile_viewed');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // TODO: Navigate to edit profile
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit profile coming soon!')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Header
            _buildProfileHeader(),
            
            const SizedBox(height: 24),
            
            // Personal Information
            _buildSection(
              title: 'Personal Information',
              icon: Icons.person,
              children: [
                _buildInfoTile('Full Name', _driverData['name'], Icons.person_outline),
                _buildInfoTile('Email', _driverData['email'], Icons.email_outlined),
                _buildInfoTile('Phone', _driverData['phone'], Icons.phone_outlined),
                _buildInfoTile('Address', _driverData['address'], Icons.location_on_outlined),
                _buildInfoTile('Aadhar Number', _driverData['aadhar'], Icons.credit_card),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Bank Details
            _buildSection(
              title: 'Bank Details',
              icon: Icons.account_balance,
              children: [
                _buildInfoTile('Bank Name', _driverData['bankName'], Icons.account_balance),
                _buildInfoTile('IFSC Code', _driverData['ifsc'], Icons.code),
                _buildInfoTile('Account Number', _driverData['accountNumber'], Icons.account_balance_wallet),
                _buildInfoTile('Branch', _driverData['branch'], Icons.location_city),
                _buildInfoTile('UPI ID', _driverData['upiId'], Icons.payment),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Statistics
            _buildSection(
              title: 'Statistics',
              icon: Icons.analytics,
              children: [
                _buildInfoTile('Join Date', _driverData['joinDate'], Icons.calendar_today),
                _buildInfoTile('Total Deliveries', '${_driverData['totalDeliveries']}', Icons.local_shipping),
                _buildInfoTile('Rating', '${_driverData['rating']} ⭐', Icons.star),
                _buildInfoTile('Total Earnings', '₹${_driverData['totalEarnings']}', Icons.currency_rupee),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Settings
            _buildSection(
              title: 'Settings',
              icon: Icons.settings,
              children: [
                _buildActionTile('Developer Portal', Icons.developer_mode, () {
                  context.push('/driver_dev_settings');
                }),
                _buildActionTile('Help & Support', Icons.help_outline, () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Help & Support coming soon!')),
                  );
                }),
                _buildActionTile('Privacy Policy', Icons.privacy_tip_outlined, () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Privacy Policy coming soon!')),
                  );
                }),
              ],
            ),
            
            const SizedBox(height: 30),
            
            // Logout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _showLogoutDialog,
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.secondary,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Profile Avatar
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(40),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.person,
              size: 40,
              color: AppColors.primary,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Name
          Text(
            _driverData['name'],
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          
          const SizedBox(height: 4),
          
          // Status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Active Driver',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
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
          // Section Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                Icon(icon, color: AppColors.primary, size: 24),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          
          // Section Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(String title, IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 20, color: AppColors.primary),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _logout();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _logout() {
    AppLogger.userAction('driver_logout');

    // Clear any stored data
    // In real app, clear authentication state

    // Force splash screen to show again
    // In a real app, you'd update shared preferences or state

    // Navigate to splash screen (which will show splash then login)
    context.go('/');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Logged out successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }
}
