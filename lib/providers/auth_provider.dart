import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  
  User? _user;
  Map<String, dynamic>? _profile;
  bool _isLoading = false;
  String? _errorMessage;
  
  User? get user => _user;
  Map<String, dynamic>? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;
  
  AuthProvider() {
    _init();
  }
  
  Future<void> _init() async {
    if (!_authService.isAvailable) {
      // Supabase not initialized, app will work in offline mode
      _user = null;
      _profile = null;
      notifyListeners();
      return;
    }
    
    _user = _authService.currentUser;
    if (_user != null) {
      await loadProfile();
    }
    
    final authStream = _authService.authStateChanges;
    if (authStream != null) {
      authStream.listen((state) {
        _user = state.session?.user;
        if (_user != null) {
          loadProfile();
        } else {
          _profile = null;
        }
        notifyListeners();
      });
    }
    
    notifyListeners();
  }
  
  Future<void> loadProfile() async {
    if (_user == null) return;
    try {
      _profile = await _authService.getProfile();
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }
  
  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    try {
      final response = await _authService.signUp(
        email: email,
        password: password,
        name: name,
      );
      
      if (response.user != null) {
        _user = response.user;
        await loadProfile();
        _isLoading = false;
        notifyListeners();
        return true;
      }
      
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    try {
      final response = await _authService.signIn(
        email: email,
        password: password,
      );
      
      if (response.user != null) {
        _user = response.user;
        await loadProfile();
        _isLoading = false;
        notifyListeners();
        return true;
      }
      
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  Future<void> signOut() async {
    await _authService.signOut();
    _user = null;
    _profile = null;
    notifyListeners();
  }
  
  Future<bool> resetPassword(String email) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    try {
      await _authService.resetPassword(email);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  Future<bool> updateProfile({
    String? name,
    String? avatarUrl,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    try {
      await _authService.updateProfile(
        name: name,
        avatarUrl: avatarUrl,
      );
      await loadProfile();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
