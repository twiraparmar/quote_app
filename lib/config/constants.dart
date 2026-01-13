class AppConstants {
  // API
  static const String zenQuotesApiUrl = 'https://zenquotes.io/api/random';
  
  // Storage Keys
  static const String favoritesKey = 'favorite_quotes';
  static const String collectionsKey = 'collections';
  static const String settingsKey = 'app_settings';
  static const String lastDailyQuoteDateKey = 'last_daily_quote_date';
  static const String dailyQuoteIdKey = 'daily_quote_id';
  static const String notificationTimeKey = 'notification_time';
  static const String fontSizeKey = 'font_size';
  static const String selectedThemeKey = 'selected_theme';
  
  // Categories
  static const List<String> categories = [
    'Motivation',
    'Love',
    'Success',
    'Wisdom',
    'Humor',
  ];
  
  // Font Sizes
  static const double minFontSize = 16.0;
  static const double maxFontSize = 32.0;
  static const double defaultFontSize = 24.0;
  
  // Default Notification Time
  static const String defaultNotificationTime = '08:00';
  
  // Quote Card Styles
  static const List<String> cardStyles = [
    'Classic',
    'Modern',
    'Minimalist',
    'Gradient',
    'Dark',
  ];
}

class AppStrings {
  // Common
  static const String appName = 'Daily Inspiration';
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String share = 'Share';
  static const String favorite = 'Favorite';
  static const String favorited = 'Favorited';
  
  // Auth
  static const String signUp = 'Sign Up';
  static const String signIn = 'Sign In';
  static const String signOut = 'Sign Out';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String resetPassword = 'Reset Password';
  static const String alreadyHaveAccount = 'Already have an account?';
  static const String dontHaveAccount = "Don't have an account?";
  static const String name = 'Name';
  
  // Quotes
  static const String newQuote = 'New Quote';
  static const String quoteOfTheDay = 'Quote of the Day';
  static const String browseQuotes = 'Browse All Quotes';
  static const String searchQuotes = 'Search Quotes';
  static const String searchByAuthor = 'Search by Author';
  static const String noQuotesFound = 'No quotes found';
  static const String pullToRefresh = 'Pull to refresh';
  
  // Collections
  static const String collections = 'Collections';
  static const String createCollection = 'Create Collection';
  static const String collectionName = 'Collection Name';
  static const String addToCollection = 'Add to Collection';
  static const String removeFromCollection = 'Remove from Collection';
  static const String noCollections = 'No collections yet';
  
  // Settings
  static const String settings = 'Settings';
  static const String darkMode = 'Dark Mode';
  static const String theme = 'Theme';
  static const String fontSize = 'Font Size';
  static const String notifications = 'Notifications';
  static const String notificationTime = 'Notification Time';
  
  // Profile
  static const String profile = 'Profile';
  static const String editProfile = 'Edit Profile';
  static const String changeAvatar = 'Change Avatar';
  
  // Errors
  static const String errorLoadingQuote = 'Error loading quote';
  static const String errorSigningIn = 'Error signing in';
  static const String errorSigningUp = 'Error signing up';
  static const String errorResettingPassword = 'Error resetting password';
  static const String invalidEmail = 'Invalid email';
  static const String passwordTooShort = 'Password must be at least 6 characters';
  static const String passwordsDontMatch = 'Passwords do not match';
}
