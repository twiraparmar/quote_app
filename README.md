# Daily Inspiration - Quote App

A comprehensive Flutter mobile application for discovering, saving, and sharing inspirational quotes with full authentication, cloud sync, and advanced features.

## Features

### ✅ Currently Implemented
- **Random Quote Display** - Shows random quotes from ZenQuotes API
- **Favorites (Local)** - Save favorite quotes locally
- **Share Functionality** - Share quotes as text
- **Dark Mode** - Toggle between light and dark themes
- **Modern UI** - Clean, beautiful interface

### 🚧 In Progress / To Be Implemented
- **Authentication** - Sign up, login, password reset with Supabase
- **Quote Browsing** - Browse quotes by category, search by keyword/author
- **Collections** - Create custom quote collections
- **Daily Quote** - Quote of the day with daily rotation
- **Notifications** - Local push notifications for daily quotes
- **Quote Cards** - Generate and save quote cards as images
- **Additional Themes** - Multiple theme options
- **Font Size** - Adjustable quote font size
- **Home Widget** - iOS/Android home screen widget

## Technical Stack

- **Framework**: Flutter 3.9.2+
- **State Management**: Provider
- **Backend**: Supabase (Auth + Database)
- **API**: ZenQuotes API (for random quotes)
- **Storage**: SharedPreferences (local) + Supabase (cloud)
- **Notifications**: flutter_local_notifications
- **Image Generation**: image package

## Prerequisites

- Flutter SDK 3.9.2 or higher
- Dart SDK
- Supabase account (for full features)
- Android Studio / Xcode (for mobile development)

## Setup Instructions

### 1. Clone and Install Dependencies

```bash
git clone <repository-url>
cd brewapps_project
flutter pub get
```

### 2. Configure Supabase (Required for Auth & Cloud Features)

1. Create a Supabase account at [supabase.com](https://supabase.com)
2. Create a new project
3. Copy your project URL and anon key
4. Edit `lib/config/supabase_config.dart`:
   ```dart
   static const String supabaseUrl = 'YOUR_PROJECT_URL';
   static const String supabaseAnonKey = 'YOUR_ANON_KEY';
   ```

### 3. Set Up Database

1. Open Supabase Dashboard → SQL Editor
2. Run the SQL script from `SUPABASE_SETUP.md`
3. This creates all necessary tables and policies

### 4. Seed Quotes

You need to populate the database with 100+ quotes. Options:
- Use Supabase dashboard to import CSV
- Create a script to fetch from ZenQuotes and insert
- Use the Supabase API to bulk insert

### 5. Run the App

```bash
flutter run
```

## Project Structure

```
lib/
├── config/
│   ├── constants.dart          # App constants and strings
│   └── supabase_config.dart    # Supabase configuration
├── models/
│   └── quote.dart              # Quote data model
├── services/
│   ├── supabase_service.dart   # Supabase initialization
│   ├── auth_service.dart      # Authentication service
│   ├── quote_service.dart     # Quote fetching (ZenQuotes + Supabase)
│   ├── favorites_service.dart # Favorites management
│   ├── collections_service.dart # Collections management
│   ├── daily_quote_service.dart # Daily quote logic
│   ├── notification_service.dart # Push notifications
│   └── quote_card_service.dart  # Quote card generation
├── providers/
│   ├── auth_provider.dart     # Auth state management
│   ├── quote_provider.dart    # Quote state management
│   ├── favorites_provider.dart # Favorites state
│   ├── collections_provider.dart # Collections state
│   └── theme_provider.dart    # Theme management
├── screens/
│   ├── auth/                  # Authentication screens
│   ├── home_screen.dart       # Main home screen
│   ├── favorites_screen.dart  # Favorites list
│   ├── collections_screen.dart # Collections management
│   └── settings_screen.dart   # App settings
└── widgets/
    ├── menu_drawer.dart       # Navigation drawer
    └── quote_card_widget.dart # Quote card display
```

## Implementation Status

See `IMPLEMENTATION_STATUS.md` for detailed feature checklist.

See `IMPLEMENTATION_GUIDE.md` for step-by-step implementation guide.

See `SUPABASE_SETUP.md` for database setup instructions.

## Features Breakdown

### 1. Authentication & User Accounts (15 marks)
- [ ] Sign up with email/password
- [ ] Login/logout functionality
- [ ] Password reset flow
- [ ] User profile screen (name, avatar)
- [ ] Session persistence

### 2. Quote Browsing & Discovery (20 marks)
- [ ] Home feed with pagination
- [ ] Browse by category (5 categories)
- [ ] Search by keyword
- [ ] Search by author
- [ ] Pull-to-refresh
- [ ] Loading/empty states

### 3. Favorites & Collections (15 marks)
- [x] Save favorites (local)
- [x] View favorites
- [ ] Create collections
- [ ] Add/remove from collections
- [ ] Cloud sync

### 4. Daily Quote & Notifications (10 marks)
- [ ] Quote of the day
- [ ] Daily rotation
- [ ] Push notifications
- [ ] Notification time settings

### 5. Sharing & Export (10 marks)
- [x] Share as text
- [ ] Generate quote cards
- [ ] Save as image
- [ ] Multiple card styles

### 6. Personalization (10 marks)
- [x] Dark mode
- [ ] Additional themes
- [ ] Font size adjustment
- [ ] Settings sync

### 7. Widget (10 marks)
- [ ] Home screen widget
- [ ] Daily updates
- [ ] Widget tap to open app

### 8. Code Quality (10 marks)
- [x] Clean structure
- [x] Naming conventions
- [ ] No hardcoded strings
- [ ] Error handling
- [x] README

## Development Notes

- Supabase integration is optional - app works without it for basic features
- Local favorites work without authentication
- Cloud sync requires Supabase setup
- Widget implementation requires platform-specific code

## License

This project is open source and available for use.

## Support

For setup issues, refer to:
- `SUPABASE_SETUP.md` for database configuration
- `IMPLEMENTATION_GUIDE.md` for feature implementation
- `IMPLEMENTATION_STATUS.md` for current progress
