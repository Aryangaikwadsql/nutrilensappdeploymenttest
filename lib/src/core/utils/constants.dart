class AppConstants {
  // App Info
  static const String appName = 'Nutrilens';
  static const String appVersion = '1.0.0';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String mealsCollection = 'meals';
  static const String nutritionCollection = 'nutrition';
  
  // API Endpoints
  static const String nutritionApiBaseUrl = 'https://api.nutrition.com/v1';
  static const String foodRecognitionEndpoint = '/food-recognition';
  
  // Storage Paths
  static const String userImagesPath = 'user_images';
  static const String foodImagesPath = 'food_images';
  
  // Default Values
  static const double defaultCalorieGoal = 2000.0;
  static const double defaultProteinGoal = 50.0;
  static const double defaultCarbsGoal = 300.0;
  static const double defaultFatGoal = 65.0;
  
  // Colors
  static const Color primaryColor = Color(0xFF4CAF50);
  static const Color secondaryColor = Color(0xFF8BC34A);
  static const Color accentColor = Color(0xFFFF9800);
  static const Color errorColor = Color(0xFFF44336);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color warningColor = Color(0xFFFFC107);
  static const Color infoColor = Color(0xFF2196F3);
  
  // Text Styles
  static const TextStyle headingStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );
  
  static const TextStyle subheadingStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black54,
  );
  
  static const TextStyle bodyStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: Colors.black87,
  );
  
  // Spacing
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  static const double defaultRadius = 12.0;
  
  // Animation Duration
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  
  // Image Quality
  static const int imageQuality = 85;
  static const int thumbnailQuality = 50;
}
