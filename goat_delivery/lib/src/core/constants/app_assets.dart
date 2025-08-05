/// GOAT DELIVERY App Assets Constants
/// 
/// Centralized asset path management for:
/// - Branding assets (logos, icons)
/// - Images (illustrations, photos)
/// - Animations (Lottie files)
/// - Icons (custom SVG icons)
class AppAssets {
  AppAssets._();

  // Base Paths
  static const String _branding = 'assets/branding';
  static const String _images = 'assets/images';
  static const String _animations = 'assets/animations';
  static const String _icons = 'assets/icons';

  // Branding Assets
  static const String goatLogo = '$_branding/goat_logo.svg';
  static const String goatLogoDark = '$_branding/goat_logo_dark.svg';
  static const String goatAppIcon = '$_branding/goat_app_icon.png';
  static const String goatLogoAdaptive = '$_branding/goat_logo_adaptive.png';
  static const String appWordmark = '$_branding/app_wordmark.svg';
  static const String appWordmarkDark = '$_branding/app_wordmark_dark.svg';

  // Onboarding Images
  static const String onboarding1 = '$_images/onboarding_1.svg';
  static const String onboarding2 = '$_images/onboarding_2.svg';
  static const String onboarding3 = '$_images/onboarding_3.svg';
  static const String onboardingBackground = '$_images/onboarding_bg.svg';

  // Authentication Images
  static const String loginIllustration = '$_images/login_illustration.svg';
  static const String signupIllustration = '$_images/signup_illustration.svg';
  static const String forgotPasswordIllustration = '$_images/forgot_password.svg';
  static const String otpVerificationIllustration = '$_images/otp_verification.svg';

  // Empty State Images
  static const String emptyCart = '$_images/empty_cart.svg';
  static const String emptyOrders = '$_images/empty_orders.svg';
  static const String emptySearch = '$_images/empty_search.svg';
  static const String noInternet = '$_images/no_internet.svg';
  static const String errorState = '$_images/error_state.svg';

  // Product Category Images
  static const String goatMeatCategory = '$_images/categories/goat_meat.jpg';
  static const String beefCategory = '$_images/categories/beef.jpg';
  static const String muttonCategory = '$_images/categories/mutton.jpg';
  static const String chickenCategory = '$_images/categories/chicken.jpg';
  static const String seafoodCategory = '$_images/categories/seafood.jpg';

  // Delivery Images
  static const String deliveryTruck = '$_images/delivery_truck.svg';
  static const String deliveryBoy = '$_images/delivery_boy.svg';
  static const String packageDelivered = '$_images/package_delivered.svg';
  static const String trackingMap = '$_images/tracking_map.svg';

  // Profile & User Images
  static const String defaultAvatar = '$_images/default_avatar.svg';
  static const String customerProfile = '$_images/customer_profile.svg';
  static const String driverProfile = '$_images/driver_profile.svg';

  // Payment Images
  static const String creditCard = '$_images/credit_card.svg';
  static const String digitalWallet = '$_images/digital_wallet.svg';
  static const String cashOnDelivery = '$_images/cash_on_delivery.svg';
  static const String paymentSuccess = '$_images/payment_success.svg';

  // Animations (Lottie)
  static const String loadingAnimation = '$_animations/loading.json';
  static const String successAnimation = '$_animations/success.json';
  static const String errorAnimation = '$_animations/error.json';
  static const String deliveryAnimation = '$_animations/delivery.json';
  static const String orderConfirmedAnimation = '$_animations/order_confirmed.json';
  static const String searchingAnimation = '$_animations/searching.json';
  static const String emptyStateAnimation = '$_animations/empty_state.json';
  static const String locationAnimation = '$_animations/location.json';

  // Custom Icons
  static const String homeIcon = '$_icons/home.svg';
  static const String searchIcon = '$_icons/search.svg';
  static const String cartIcon = '$_icons/cart.svg';
  static const String ordersIcon = '$_icons/orders.svg';
  static const String profileIcon = '$_icons/profile.svg';
  static const String locationIcon = '$_icons/location.svg';
  static const String phoneIcon = '$_icons/phone.svg';
  static const String emailIcon = '$_icons/email.svg';
  static const String lockIcon = '$_icons/lock.svg';
  static const String eyeIcon = '$_icons/eye.svg';
  static const String eyeOffIcon = '$_icons/eye_off.svg';
  static const String backIcon = '$_icons/back.svg';
  static const String forwardIcon = '$_icons/forward.svg';
  static const String closeIcon = '$_icons/close.svg';
  static const String checkIcon = '$_icons/check.svg';
  static const String starIcon = '$_icons/star.svg';
  static const String heartIcon = '$_icons/heart.svg';
  static const String shareIcon = '$_icons/share.svg';
  static const String filterIcon = '$_icons/filter.svg';
  static const String sortIcon = '$_icons/sort.svg';
  static const String notificationIcon = '$_icons/notification.svg';
  static const String settingsIcon = '$_icons/settings.svg';
  static const String helpIcon = '$_icons/help.svg';
  static const String logoutIcon = '$_icons/logout.svg';

  // Delivery Status Icons
  static const String orderPlacedIcon = '$_icons/order_placed.svg';
  static const String orderConfirmedIcon = '$_icons/order_confirmed.svg';
  static const String preparingIcon = '$_icons/preparing.svg';
  static const String onTheWayIcon = '$_icons/on_the_way.svg';
  static const String deliveredIcon = '$_icons/delivered.svg';
  static const String cancelledIcon = '$_icons/cancelled.svg';

  // Payment Method Icons
  static const String visaIcon = '$_icons/visa.svg';
  static const String mastercardIcon = '$_icons/mastercard.svg';
  static const String paypalIcon = '$_icons/paypal.svg';
  static const String googlePayIcon = '$_icons/google_pay.svg';
  static const String applePayIcon = '$_icons/apple_pay.svg';
  static const String upiIcon = '$_icons/upi.svg';
  static const String netBankingIcon = '$_icons/net_banking.svg';

  // Social Media Icons
  static const String facebookIcon = '$_icons/facebook.svg';
  static const String twitterIcon = '$_icons/twitter.svg';
  static const String instagramIcon = '$_icons/instagram.svg';
  static const String linkedinIcon = '$_icons/linkedin.svg';
  static const String whatsappIcon = '$_icons/whatsapp.svg';

  // Meat Type Icons
  static const String goatIcon = '$_icons/goat.svg';
  static const String cowIcon = '$_icons/cow.svg';
  static const String sheepIcon = '$_icons/sheep.svg';
  static const String chickenIcon = '$_icons/chicken.svg';
  static const String fishIcon = '$_icons/fish.svg';

  // Quality Badges
  static const String freshBadge = '$_icons/fresh_badge.svg';
  static const String organicBadge = '$_icons/organic_badge.svg';
  static const String halalBadge = '$_icons/halal_badge.svg';
  static const String premiumBadge = '$_icons/premium_badge.svg';

  // Helper Methods
  static String getCategoryImage(String category) {
    switch (category.toLowerCase()) {
      case 'goat':
      case 'goat_meat':
        return goatMeatCategory;
      case 'beef':
        return beefCategory;
      case 'mutton':
      case 'lamb':
        return muttonCategory;
      case 'chicken':
      case 'poultry':
        return chickenCategory;
      case 'seafood':
      case 'fish':
        return seafoodCategory;
      default:
        return goatMeatCategory;
    }
  }

  static String getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'placed':
      case 'pending':
        return orderPlacedIcon;
      case 'confirmed':
        return orderConfirmedIcon;
      case 'preparing':
        return preparingIcon;
      case 'on_the_way':
      case 'ontheway':
        return onTheWayIcon;
      case 'delivered':
        return deliveredIcon;
      case 'cancelled':
        return cancelledIcon;
      default:
        return orderPlacedIcon;
    }
  }

  static String getPaymentMethodIcon(String method) {
    switch (method.toLowerCase()) {
      case 'visa':
        return visaIcon;
      case 'mastercard':
        return mastercardIcon;
      case 'paypal':
        return paypalIcon;
      case 'google_pay':
      case 'googlepay':
        return googlePayIcon;
      case 'apple_pay':
      case 'applepay':
        return applePayIcon;
      case 'upi':
        return upiIcon;
      case 'net_banking':
      case 'netbanking':
        return netBankingIcon;
      case 'cash':
      case 'cod':
        return cashOnDelivery;
      default:
        return creditCard;
    }
  }

  static String getMeatTypeIcon(String meatType) {
    switch (meatType.toLowerCase()) {
      case 'goat':
      case 'goat_meat':
        return goatIcon;
      case 'beef':
      case 'cow':
        return cowIcon;
      case 'mutton':
      case 'lamb':
      case 'sheep':
        return sheepIcon;
      case 'chicken':
      case 'poultry':
        return chickenIcon;
      case 'fish':
      case 'seafood':
        return fishIcon;
      default:
        return goatIcon;
    }
  }

  // Asset validation
  static List<String> getAllAssets() {
    return [
      // Branding
      goatLogo, goatLogoDark, goatAppIcon, goatLogoAdaptive,
      appWordmark, appWordmarkDark,
      
      // Onboarding
      onboarding1, onboarding2, onboarding3, onboardingBackground,
      
      // Authentication
      loginIllustration, signupIllustration, forgotPasswordIllustration,
      otpVerificationIllustration,
      
      // Empty States
      emptyCart, emptyOrders, emptySearch, noInternet, errorState,
      
      // Categories
      goatMeatCategory, beefCategory, muttonCategory, chickenCategory, seafoodCategory,
      
      // Delivery
      deliveryTruck, deliveryBoy, packageDelivered, trackingMap,
      
      // Profile
      defaultAvatar, customerProfile, driverProfile,
      
      // Payment
      creditCard, digitalWallet, cashOnDelivery, paymentSuccess,
      
      // Animations
      loadingAnimation, successAnimation, errorAnimation, deliveryAnimation,
      orderConfirmedAnimation, searchingAnimation, emptyStateAnimation, locationAnimation,
    ];
  }
}
