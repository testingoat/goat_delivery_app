import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_page.freezed.dart';
part 'onboarding_page.g.dart';

/// Onboarding page data model for GOAT DELIVERY
/// 
/// Represents individual onboarding screens with content and actions
@freezed
class OnboardingPage with _$OnboardingPage {
  const factory OnboardingPage({
    required String id,
    required String title,
    required String subtitle,
    required String description,
    required String imagePath,
    required String animationPath,
    String? backgroundColor,
    String? primaryColor,
    String? secondaryColor,
    List<OnboardingFeature>? features,
    OnboardingAction? primaryAction,
    OnboardingAction? secondaryAction,
    bool? isSkippable,
    int? order,
  }) = _OnboardingPage;

  factory OnboardingPage.fromJson(Map<String, dynamic> json) => 
      _$OnboardingPageFromJson(json);
}

/// Onboarding feature highlight
@freezed
class OnboardingFeature with _$OnboardingFeature {
  const factory OnboardingFeature({
    required String title,
    required String description,
    required String iconPath,
    String? color,
  }) = _OnboardingFeature;

  factory OnboardingFeature.fromJson(Map<String, dynamic> json) => 
      _$OnboardingFeatureFromJson(json);
}

/// Onboarding action (button)
@freezed
class OnboardingAction with _$OnboardingAction {
  const factory OnboardingAction({
    required String text,
    required OnboardingActionType type,
    String? route,
    Map<String, dynamic>? data,
  }) = _OnboardingAction;

  factory OnboardingAction.fromJson(Map<String, dynamic> json) => 
      _$OnboardingActionFromJson(json);
}

/// Onboarding action types
@JsonEnum()
enum OnboardingActionType {
  @JsonValue('next')
  next,
  
  @JsonValue('skip')
  skip,
  
  @JsonValue('get_started')
  getStarted,
  
  @JsonValue('sign_up')
  signUp,
  
  @JsonValue('sign_in')
  signIn,
  
  @JsonValue('navigate')
  navigate,
  
  @JsonValue('custom')
  custom,
}

/// Predefined onboarding pages for GOAT DELIVERY
class OnboardingPages {
  static const List<OnboardingPage> pages = [
    OnboardingPage(
      id: 'welcome',
      title: 'Welcome to GOAT DELIVERY',
      subtitle: 'Premium Livestock & Meat Marketplace',
      description: 'Discover the finest quality livestock and meat products delivered fresh to your doorstep. Join thousands of satisfied customers who trust GOAT DELIVERY for their premium meat needs.',
      imagePath: 'assets/images/onboarding_1.svg',
      animationPath: 'assets/animations/welcome.json',
      backgroundColor: '#004D40',
      primaryColor: '#C4622D',
      secondaryColor: '#F2A541',
      features: [
        OnboardingFeature(
          title: 'Premium Quality',
          description: 'Hand-selected livestock and meat products',
          iconPath: 'assets/icons/premium_badge.svg',
          color: '#C4622D',
        ),
        OnboardingFeature(
          title: 'Fresh Delivery',
          description: 'Temperature-controlled delivery to your door',
          iconPath: 'assets/icons/delivery_truck.svg',
          color: '#F2A541',
        ),
        OnboardingFeature(
          title: 'Trusted Sellers',
          description: 'Verified and certified meat suppliers',
          iconPath: 'assets/icons/verified_seller.svg',
          color: '#004D40',
        ),
      ],
      primaryAction: OnboardingAction(
        text: 'Get Started',
        type: OnboardingActionType.next,
      ),
      secondaryAction: OnboardingAction(
        text: 'Skip',
        type: OnboardingActionType.skip,
      ),
      isSkippable: true,
      order: 1,
    ),
    
    OnboardingPage(
      id: 'browse_products',
      title: 'Browse Premium Products',
      subtitle: 'Goat, Beef, Mutton & More',
      description: 'Explore our extensive catalog of premium livestock and meat products. From fresh goat meat to premium beef cuts, find exactly what you need with detailed product information and customer reviews.',
      imagePath: 'assets/images/onboarding_2.svg',
      animationPath: 'assets/animations/browse_products.json',
      backgroundColor: '#C4622D',
      primaryColor: '#FFFFFF',
      secondaryColor: '#F2A541',
      features: [
        OnboardingFeature(
          title: 'Wide Selection',
          description: 'Goat, beef, mutton, chicken, and seafood',
          iconPath: 'assets/icons/meat_variety.svg',
          color: '#FFFFFF',
        ),
        OnboardingFeature(
          title: 'Detailed Info',
          description: 'Complete product details and nutritional info',
          iconPath: 'assets/icons/product_info.svg',
          color: '#F2A541',
        ),
        OnboardingFeature(
          title: 'Customer Reviews',
          description: 'Real reviews from verified customers',
          iconPath: 'assets/icons/reviews.svg',
          color: '#004D40',
        ),
      ],
      primaryAction: OnboardingAction(
        text: 'Continue',
        type: OnboardingActionType.next,
      ),
      secondaryAction: OnboardingAction(
        text: 'Skip',
        type: OnboardingActionType.skip,
      ),
      isSkippable: true,
      order: 2,
    ),
    
    OnboardingPage(
      id: 'real_time_tracking',
      title: 'Real-Time Order Tracking',
      subtitle: 'Know Exactly Where Your Order Is',
      description: 'Track your order from preparation to delivery with real-time updates. Get notifications at every step and know exactly when your fresh meat will arrive at your doorstep.',
      imagePath: 'assets/images/onboarding_3.svg',
      animationPath: 'assets/animations/order_tracking.json',
      backgroundColor: '#F2A541',
      primaryColor: '#004D40',
      secondaryColor: '#C4622D',
      features: [
        OnboardingFeature(
          title: 'Live Tracking',
          description: 'Real-time GPS tracking of your delivery',
          iconPath: 'assets/icons/gps_tracking.svg',
          color: '#004D40',
        ),
        OnboardingFeature(
          title: 'Push Notifications',
          description: 'Instant updates on order status changes',
          iconPath: 'assets/icons/notifications.svg',
          color: '#C4622D',
        ),
        OnboardingFeature(
          title: 'ETA Updates',
          description: 'Accurate delivery time estimates',
          iconPath: 'assets/icons/clock.svg',
          color: '#004D40',
        ),
      ],
      primaryAction: OnboardingAction(
        text: 'Start Shopping',
        type: OnboardingActionType.getStarted,
        route: '/role-selection',
      ),
      secondaryAction: OnboardingAction(
        text: 'Sign In',
        type: OnboardingActionType.signIn,
        route: '/auth/signin',
      ),
      isSkippable: false,
      order: 3,
    ),
  ];
  
  /// Get onboarding page by ID
  static OnboardingPage? getPageById(String id) {
    try {
      return pages.firstWhere((page) => page.id == id);
    } catch (e) {
      return null;
    }
  }
  
  /// Get onboarding page by order
  static OnboardingPage? getPageByOrder(int order) {
    try {
      return pages.firstWhere((page) => page.order == order);
    } catch (e) {
      return null;
    }
  }
  
  /// Get total number of onboarding pages
  static int get totalPages => pages.length;
  
  /// Get pages sorted by order
  static List<OnboardingPage> get sortedPages {
    final sortedList = List<OnboardingPage>.from(pages);
    sortedList.sort((a, b) => (a.order ?? 0).compareTo(b.order ?? 0));
    return sortedList;
  }
}

/// Onboarding state management
@freezed
class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    @Default(0) int currentPageIndex,
    @Default(false) bool isCompleted,
    @Default(false) bool isSkipped,
    @Default([]) List<String> viewedPages,
    DateTime? startedAt,
    DateTime? completedAt,
    String? selectedUserRole,
  }) = _OnboardingState;

  factory OnboardingState.fromJson(Map<String, dynamic> json) => 
      _$OnboardingStateFromJson(json);
}

/// Extensions for OnboardingState
extension OnboardingStateExtensions on OnboardingState {
  /// Check if this is the first page
  bool get isFirstPage => currentPageIndex == 0;
  
  /// Check if this is the last page
  bool get isLastPage => currentPageIndex >= OnboardingPages.totalPages - 1;
  
  /// Get current page
  OnboardingPage? get currentPage {
    if (currentPageIndex < 0 || currentPageIndex >= OnboardingPages.totalPages) {
      return null;
    }
    return OnboardingPages.sortedPages[currentPageIndex];
  }
  
  /// Get next page
  OnboardingPage? get nextPage {
    if (isLastPage) return null;
    return OnboardingPages.sortedPages[currentPageIndex + 1];
  }
  
  /// Get previous page
  OnboardingPage? get previousPage {
    if (isFirstPage) return null;
    return OnboardingPages.sortedPages[currentPageIndex - 1];
  }
  
  /// Get progress percentage
  double get progress => (currentPageIndex + 1) / OnboardingPages.totalPages;
  
  /// Check if page has been viewed
  bool hasViewedPage(String pageId) => viewedPages.contains(pageId);
  
  /// Get total time spent in onboarding
  Duration? get totalTimeSpent {
    if (startedAt == null) return null;
    final endTime = completedAt ?? DateTime.now();
    return endTime.difference(startedAt!);
  }
}
