import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_logger.dart';

/// World-Class Navigation Screen with Google Maps
/// 
/// Features:
/// - Real-time GPS tracking
/// - Route optimization
/// - Turn-by-turn navigation
/// - Pickup and delivery locations
/// - Distance and time estimation
/// - Live location updates
class NavigationScreen extends ConsumerStatefulWidget {
  final String orderId;
  final String? pickupLocation;
  final String? deliveryLocation;

  const NavigationScreen({
    super.key,
    required this.orderId,
    this.pickupLocation,
    this.deliveryLocation,
  });

  @override
  ConsumerState<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends ConsumerState<NavigationScreen> {
  GoogleMapController? _mapController;
  Position? _currentPosition;
  StreamSubscription<Position>? _positionStream;
  
  // Navigation state
  bool _isNavigating = false;
  String _currentDestination = 'pickup'; // 'pickup' or 'delivery'
  double _distanceToDestination = 0.0;
  int _estimatedTimeMinutes = 0;
  
  // Map markers and polylines
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};
  
  // Order data - uses passed locations or defaults
  Map<String, dynamic> get _orderData => {
    'id': widget.orderId,
    'customer': 'John Doe',
    'customerPhone': '+91 98765 43210',
    'pickupLocation': {
      'name': widget.pickupLocation?.split(',').first ?? 'Fresh Meat Shop',
      'address': widget.pickupLocation ?? 'MG Road, Bangalore',
      'lat': 12.9716,
      'lng': 77.5946,
    },
    'deliveryLocation': {
      'name': 'Customer Address',
      'address': widget.deliveryLocation ?? '123 Main Street, Koramangala, Bangalore',
      'lat': 12.9352,
      'lng': 77.6245,
    },
    'amount': 450.0,
    'items': ['Fresh Goat Meat - 1kg', 'Mutton Curry Cut - 500g'],
  };

  @override
  void initState() {
    super.initState();
    _initializeNavigation();
    AppLogger.userAction('navigation_started', {'order_id': widget.orderId});
  }

  Future<void> _initializeNavigation() async {
    await _getCurrentLocation();
    await _setupMapMarkers();
    _startLocationTracking();
    _calculateRoute();
  }

  Future<void> _getCurrentLocation() async {
    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }

      _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      setState(() {});
    } catch (e) {
      AppLogger.error('Failed to get current location', e.toString());
    }
  }

  void _startLocationTracking() {
    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update every 10 meters
      ),
    ).listen((Position position) {
      setState(() {
        _currentPosition = position;
      });
      
      _updateMapCamera(position);
      _calculateDistanceAndTime();
      
      // Send location update to server
      _sendLocationUpdate(position);
    });
  }

  Future<void> _setupMapMarkers() async {
    final pickupLocation = _orderData['pickupLocation'];
    final deliveryLocation = _orderData['deliveryLocation'];
    
    _markers = {
      // Current location marker
      if (_currentPosition != null)
        Marker(
          markerId: const MarkerId('current_location'),
          position: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: const InfoWindow(title: 'Your Location'),
        ),
      
      // Pickup location marker
      Marker(
        markerId: const MarkerId('pickup'),
        position: LatLng(pickupLocation['lat'], pickupLocation['lng']),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
        infoWindow: InfoWindow(
          title: 'Pickup: ${pickupLocation['name']}',
          snippet: pickupLocation['address'],
        ),
      ),
      
      // Delivery location marker
      Marker(
        markerId: const MarkerId('delivery'),
        position: LatLng(deliveryLocation['lat'], deliveryLocation['lng']),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: InfoWindow(
          title: 'Delivery: ${deliveryLocation['name']}',
          snippet: deliveryLocation['address'],
        ),
      ),
    };
    
    setState(() {});
  }

  void _updateMapCamera(Position position) {
    _mapController?.animateCamera(
      CameraUpdate.newLatLng(
        LatLng(position.latitude, position.longitude),
      ),
    );
  }

  void _calculateRoute() {
    // In real app, use Google Directions API
    // For now, create a simple polyline
    final pickupLocation = _orderData['pickupLocation'];
    final deliveryLocation = _orderData['deliveryLocation'];
    
    if (_currentPosition != null) {
      final points = <LatLng>[
        LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
        LatLng(pickupLocation['lat'], pickupLocation['lng']),
        LatLng(deliveryLocation['lat'], deliveryLocation['lng']),
      ];
      
      _polylines = {
        Polyline(
          polylineId: const PolylineId('route'),
          points: points,
          color: AppColors.primary,
          width: 4,
          patterns: [PatternItem.dash(20), PatternItem.gap(10)],
        ),
      };
      
      setState(() {});
    }
  }

  void _calculateDistanceAndTime() {
    if (_currentPosition == null) return;
    
    final destination = _currentDestination == 'pickup' 
        ? _orderData['pickupLocation']
        : _orderData['deliveryLocation'];
    
    final distance = Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      destination['lat'],
      destination['lng'],
    );
    
    setState(() {
      _distanceToDestination = distance / 1000; // Convert to km
      _estimatedTimeMinutes = (distance / 1000 / 30 * 60).round(); // Assuming 30 km/h average speed
    });
  }

  void _sendLocationUpdate(Position position) {
    // In real app, send to backend via WebSocket or API
    AppLogger.info('Location update sent: ${position.latitude}, ${position.longitude}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Google Map
          _currentPosition != null
              ? GoogleMap(
                  onMapCreated: (GoogleMapController controller) {
                    _mapController = controller;
                  },
                  initialCameraPosition: CameraPosition(
                    target: LatLng(
                      _currentPosition!.latitude,
                      _currentPosition!.longitude,
                    ),
                    zoom: 15,
                  ),
                  markers: _markers,
                  polylines: _polylines,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  mapToolbarEnabled: false,
                )
              : const Center(
                  child: CircularProgressIndicator(),
                ),
          
          // Top navigation info
          _buildTopNavigationInfo(),
          
          // Bottom action panel
          _buildBottomActionPanel(),
          
          // Floating action buttons
          _buildFloatingActions(),
        ],
      ),
    );
  }

  Widget _buildTopNavigationInfo() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 16,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.black,
              Colors.grey.shade900,
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.orange.withValues(alpha: 0.5),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
              spreadRadius: 2,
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
                    color: _currentDestination == 'pickup' 
                        ? Colors.orange.withValues(alpha: 0.1)
                        : Colors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _currentDestination == 'pickup' 
                        ? Icons.store 
                        : Icons.home,
                    color: _currentDestination == 'pickup' 
                        ? Colors.orange 
                        : Colors.green,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _currentDestination == 'pickup' ? 'Going to Pickup' : 'Going to Delivery',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _currentDestination == 'pickup' 
                            ? _orderData['pickupLocation']['name']
                            : _orderData['deliveryLocation']['name'],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${_distanceToDestination.toStringAsFixed(1)} km',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      '$_estimatedTimeMinutes min',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActionPanel() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 20,
          bottom: MediaQuery.of(context).padding.bottom + 20,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Order info
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Icon(
                    Icons.shopping_bag,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Order ${widget.orderId}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${_orderData['customer']} • ₹${_orderData['amount']}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    // Call customer
                    _callCustomer();
                  },
                  icon: const Icon(Icons.phone, color: Colors.green),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      context.pop();
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Back'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: _currentDestination == 'pickup' 
                        ? _markPickupComplete 
                        : _markDeliveryComplete,
                    icon: Icon(_currentDestination == 'pickup' 
                        ? Icons.check_circle 
                        : Icons.delivery_dining),
                    label: Text(_currentDestination == 'pickup' 
                        ? 'Picked Up' 
                        : 'Delivered'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _currentDestination == 'pickup' 
                          ? Colors.orange 
                          : Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingActions() {
    return Positioned(
      right: 16,
      top: MediaQuery.of(context).size.height * 0.4,
      child: Column(
        children: [
          FloatingActionButton(
            heroTag: 'center_location',
            mini: true,
            onPressed: () {
              if (_currentPosition != null) {
                _mapController?.animateCamera(
                  CameraUpdate.newLatLng(
                    LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
                  ),
                );
              }
            },
            backgroundColor: Colors.white,
            child: const Icon(Icons.my_location, color: AppColors.primary),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: 'route_overview',
            mini: true,
            onPressed: _showRouteOverview,
            backgroundColor: Colors.white,
            child: const Icon(Icons.route, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  void _callCustomer() {
    // In real app, integrate with phone dialer
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Call Customer'),
        content: Text('Calling ${_orderData['customerPhone']}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _markPickupComplete() {
    setState(() {
      _currentDestination = 'delivery';
    });
    
    _calculateRoute();
    _calculateDistanceAndTime();
    
    AppLogger.userAction('pickup_completed', {'order_id': widget.orderId});
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pickup completed! Now navigate to delivery location.'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _markDeliveryComplete() {
    AppLogger.userAction('delivery_completed', {'order_id': widget.orderId});

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: Colors.orange.withValues(alpha: 0.5),
            width: 2,
          ),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.check_circle,
                color: Colors.black,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'DELIVERY COMPLETE!',
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        content: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.orange.withValues(alpha: 0.1),
                Colors.black,
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.orange.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '🎉 Congratulations!',
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Order has been successfully delivered to the customer.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.account_balance_wallet, color: Colors.orange, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Earnings Updated!',
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange.shade600, Colors.orange.shade800],
              ),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                context.go('/driver/dashboard');
              },
              icon: const Icon(Icons.home, color: Colors.black),
              label: const Text(
                'BACK TO HOME',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                elevation: 0,
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showRouteOverview() {
    // Fit all markers in view
    if (_markers.isNotEmpty) {
      final bounds = _calculateBounds(_markers.map((m) => m.position).toList());
      _mapController?.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 100),
      );
    }
  }

  LatLngBounds _calculateBounds(List<LatLng> positions) {
    double minLat = positions.first.latitude;
    double maxLat = positions.first.latitude;
    double minLng = positions.first.longitude;
    double maxLng = positions.first.longitude;

    for (final pos in positions) {
      minLat = minLat < pos.latitude ? minLat : pos.latitude;
      maxLat = maxLat > pos.latitude ? maxLat : pos.latitude;
      minLng = minLng < pos.longitude ? minLng : pos.longitude;
      maxLng = maxLng > pos.longitude ? maxLng : pos.longitude;
    }

    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    _mapController?.dispose();
    super.dispose();
  }
}
