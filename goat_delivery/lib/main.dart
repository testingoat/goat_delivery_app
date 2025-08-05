import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'src/core/presentation/splash_screen.dart';
import 'src/core/theme/app_theme.dart';
import 'src/core/utils/app_logger.dart';
import 'src/features/auth/presentation/screens/driver_login_screen.dart';
import 'src/features/auth/presentation/screens/driver_signup_screen.dart';
import 'src/features/driver/presentation/screens/driver_dashboard_screen.dart';
import 'src/features/driver/presentation/screens/order_details_screen.dart';
import 'src/features/driver/presentation/screens/delivery_tracking_screen.dart';
import 'src/features/driver/presentation/screens/driver_profile_screen.dart';
import 'src/features/driver/presentation/screens/navigation_screen.dart';
import 'src/features/driver/presentation/screens/driver_earnings_screen.dart';
import 'src/features/driver/presentation/screens/driver_deliveries_screen.dart';
import 'src/features/driver/presentation/screens/driver_ratings_screen.dart';
import 'src/features/driver/presentation/screens/driver_time_tracking_screen.dart';
import 'src/features/driver/presentation/screens/driver_orders_screen.dart';
import 'src/features/developer/presentation/screens/developer_portal_screen.dart';
import 'src/features/developer/presentation/screens/advanced_developer_portal.dart';
import 'src/features/developer/presentation/screens/developer_login_screen.dart';

/// GOAT DELIVERY - World-class livestock & meat marketplace delivery app
///
/// Features:
/// - Cross-platform Flutter app (Android + iOS)
/// - Real-time order tracking and delivery
/// - WebSocket integration for live updates
/// - Modern Material 3 design with custom branding
/// - Clean Architecture with Riverpod state management
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize app logging
  AppLogger.info('🚀 Starting GOAT DELIVERY app...');

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(
    const ProviderScope(
      child: GoatDeliveryApp(),
    ),
  );
}

/// Main App Widget with routing and theme configuration
class GoatDeliveryApp extends ConsumerWidget {
  const GoatDeliveryApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'GOAT DELIVERY',
      debugShowCheckedModeBanner: false,

      // Theme Configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      // Router Configuration
      routerConfig: _router,

      // Localization
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('hi', 'IN'),
      ],

      // Builder for global configurations
      builder: (context, child) {
        return MediaQuery(
          // Ensure text scaling doesn't break UI
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(
              MediaQuery.of(context).textScaler.scale(1.0).clamp(0.8, 1.2),
            ),
          ),
          child: child!,
        );
      },
    );
  }
}

/// App Router Configuration
final GoRouter _router = GoRouter(
  initialLocation: '/',
  debugLogDiagnostics: true,

  routes: [
    // Splash Screen Route (Root)
    GoRoute(
      path: '/',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),

    // Login Route
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const DriverLoginScreen(),
    ),

    // Signup Route
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const DriverSignupScreen(),
    ),

    // Driver Routes
    GoRoute(
      path: '/driver/dashboard',
      name: 'driver-dashboard',
      builder: (context, state) => const DriverDashboardScreen(),
    ),

    GoRoute(
      path: '/driver/profile',
      name: 'driver-profile',
      builder: (context, state) => const DriverProfileScreen(),
    ),

    // Driver Feature Routes
    GoRoute(
      path: '/driver/earnings',
      name: 'driver-earnings',
      builder: (context, state) => const DriverEarningsScreen(),
    ),

    GoRoute(
      path: '/driver/deliveries',
      name: 'driver-deliveries',
      builder: (context, state) => const DriverDeliveriesScreen(),
    ),

    GoRoute(
      path: '/driver/ratings',
      name: 'driver-ratings',
      builder: (context, state) => const DriverRatingsScreen(),
    ),

    GoRoute(
      path: '/driver/time-tracking',
      name: 'driver-time-tracking',
      builder: (context, state) => const DriverTimeTrackingScreen(),
    ),

    GoRoute(
      path: '/driver/orders',
      name: 'driver-orders',
      builder: (context, state) => const DriverOrdersScreen(),
    ),

    GoRoute(
      path: '/driver/order/:orderId',
      name: 'driver-order-details',
      builder: (context, state) {
        final orderId = state.pathParameters['orderId']!;
        return OrderDetailsScreen(orderId: orderId);
      },
    ),

    GoRoute(
      path: '/driver/delivery/:orderId',
      name: 'driver-delivery-tracking',
      builder: (context, state) {
        final orderId = state.pathParameters['orderId']!;
        return DeliveryTrackingScreen(orderId: orderId);
      },
    ),

    GoRoute(
      path: '/driver/navigate/:orderId',
      name: 'navigation',
      builder: (context, state) {
        final orderId = state.pathParameters['orderId']!;
        return NavigationScreen(
          orderId: orderId,
          pickupLocation: 'Fresh Meat Shop, MG Road',
          deliveryLocation: 'Customer Address from Order',
        );
      },
    ),

    // Developer Routes
    GoRoute(
      path: '/developer/login',
      name: 'developer-login',
      builder: (context, state) => const DeveloperLoginScreen(),
    ),

    GoRoute(
      path: '/developer/portal',
      name: 'developer-portal',
      builder: (context, state) => const AdvancedDeveloperPortal(),
    ),

    // Legacy route for backward compatibility
    GoRoute(
      path: '/driver_dev_settings',
      name: 'legacy-developer-portal',
      builder: (context, state) => const DeveloperLoginScreen(),
    ),

    // Home Route (placeholder - redirects to driver dashboard)
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const DriverDashboardScreen(),
    ),
  ],

  // Error handling
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(
      title: const Text('Error'),
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          Text(
            'Page not found: ${state.uri}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.go('/splash'),
            child: const Text('Go to Home'),
          ),
        ],
      ),
    ),
  ),
);

/// Placeholder for Onboarding Screen
class OnboardingPlaceholder extends StatelessWidget {
  const OnboardingPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Onboarding'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.waving_hand,
              size: 64,
              color: Colors.orange,
            ),
            const SizedBox(height: 16),
            Text(
              'Welcome to GOAT DELIVERY!',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Premium Livestock & Meat Delivery',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/home'),
              child: const Text('Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder for Home Screen
class HomePlaceholder extends StatelessWidget {
  const HomePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GOAT DELIVERY'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.home,
              size: 64,
              color: Colors.green,
            ),
            const SizedBox(height: 16),
            Text(
              'Home Screen',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'App is ready for development!',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/splash'),
              child: const Text('Back to Splash'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder for Sign Up Screen
class SignUpPlaceholder extends StatelessWidget {
  const SignUpPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/role-selection'),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.person_add,
              size: 64,
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            Text(
              'Sign Up Screen',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Create your GOAT DELIVERY account',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/home'),
              child: const Text('Continue to App'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder for Sign In Screen
class SignInPlaceholder extends StatelessWidget {
  const SignInPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign In'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/role-selection'),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.login,
              size: 64,
              color: Colors.green,
            ),
            const SizedBox(height: 16),
            Text(
              'Sign In Screen',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Welcome back to GOAT DELIVERY',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/home'),
              child: const Text('Sign In'),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => context.go('/role-selection'),
              child: const Text('Back to Role Selection'),
            ),
          ],
        ),
      ),
    );
  }
}
