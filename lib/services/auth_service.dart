import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_service.dart';

class AuthService {
  bool get isAvailable => SupabaseService.isInitialized;
  
  SupabaseClient? get _supabase {
    if (!isAvailable) {
      return null;
    }
    try {
      return SupabaseService.client;
    } catch (e) {
      return null;
    }
  }
  
  User? get currentUser {
    if (!isAvailable) return null;
    try {
      return _supabase?.auth.currentUser;
    } catch (e) {
      return null;
    }
  }
  
  bool get isAuthenticated => currentUser != null;
  
  Stream<AuthState>? get authStateChanges {
    if (!isAvailable) return null;
    try {
      return _supabase?.auth.onAuthStateChange;
    } catch (e) {
      return null;
    }
  }
  
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    if (_supabase == null) {
      throw Exception('Supabase is not initialized. Please configure Supabase credentials.');
    }
    
    try {
      final response = await _supabase!.auth.signUp(
        email: email,
        password: password,
        data: {'name': name},
      );
      
      if (response.user != null) {
        // Create user profile
        await _supabase!.from('user_profiles').insert({
          'id': response.user!.id,
          'name': name,
        });
      }
      
      return response;
    } catch (e) {
      rethrow;
    }
  }
  
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    if (_supabase == null) {
      throw Exception('Supabase is not initialized. Please configure Supabase credentials.');
    }
    
    try {
      return await _supabase!.auth.signInWithPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }
  
  Future<void> signOut() async {
    if (_supabase == null) return;
    await _supabase!.auth.signOut();
  }
  
  Future<void> resetPassword(String email) async {
    if (_supabase == null) {
      throw Exception('Supabase is not initialized. Please configure Supabase credentials.');
    }
    await _supabase!.auth.resetPasswordForEmail(email);
  }
  
  Future<void> updateProfile({
    String? name,
    String? avatarUrl,
  }) async {
    if (_supabase == null || currentUser == null) return;
    
    final updates = <String, dynamic>{};
    if (name != null) updates['name'] = name;
    if (avatarUrl != null) updates['avatar_url'] = avatarUrl;
    updates['updated_at'] = DateTime.now().toIso8601String();
    
    await _supabase!
        .from('user_profiles')
        .update(updates)
        .eq('id', currentUser!.id);
  }
  
  Future<Map<String, dynamic>?> getProfile() async {
    if (_supabase == null || currentUser == null) return null;
    
    final response = await _supabase!
        .from('user_profiles')
        .select()
        .eq('id', currentUser!.id)
        .single();
    
    return response;
  }
}
