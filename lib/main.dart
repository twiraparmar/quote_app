import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/auth/reset_password_screen.dart';
import 'screens/auth/profile_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/quotes/browse_quotes_screen.dart';
import 'screens/collections/collections_screen.dart';
import 'screens/collections/create_collection_screen.dart';
import 'providers/quote_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/quote_browse_provider.dart';
import 'providers/collections_provider.dart';
import 'services/supabase_service.dart';
import 'config/supabase_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase if credentials are configured
  if (SupabaseConfig.supabaseUrl != 'YOUR_SUPABASE_URL' &&
      SupabaseConfig.supabaseAnonKey != 'YOUR_SUPABASE_ANON_KEY') {
    try {
      await SupabaseService.initialize();
    } catch (e) {
      debugPrint('Supabase initialization failed: $e');
}
  }
  
  runApp(const QuoteApp());
}

class QuoteApp extends StatelessWidget {
  const QuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => QuoteProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => QuoteBrowseProvider()),
        ChangeNotifierProvider(create: (_) => CollectionsProvider()),
      ],
      child: Consumer2<ThemeProvider, AuthProvider>(
        builder: (context, themeProvider, authProvider, _) {
          return MaterialApp(
            title: 'Quote App',
            debugShowCheckedModeBanner: false,
            themeMode: themeProvider.themeMode,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF6C5CE7),
                brightness: Brightness.light,
              ),
              useMaterial3: true,
              fontFamily: 'Roboto',
              scaffoldBackgroundColor: Colors.white,
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF6C5CE7),
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
              fontFamily: 'Roboto',
              scaffoldBackgroundColor: const Color(0xFF1A1A1A),
            ),
            home: authProvider.isAuthenticated
                ? const HomeScreen()
                : const LoginScreen(),
            routes: {
              '/login': (context) => const LoginScreen(),
              '/signup': (context) => const SignUpScreen(),
              '/reset_password': (context) => const ResetPasswordScreen(),
              '/profile': (context) => const ProfileScreen(),
              '/favorites': (context) => const FavoritesScreen(),
              '/categories': (context) => const CategoriesScreen(),
              '/browse_quotes': (context) => const BrowseQuotesScreen(),
              '/collections': (context) => const CollectionsScreen(),
              '/create_collection': (context) => const CreateCollectionScreen(),
            },
          );
        },
      ),
    );
  }
}
