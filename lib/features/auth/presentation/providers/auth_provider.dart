import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ecommerce_app/features/auth/data/models/user_model.dart';

/// --------------------
/// AUTH STATE
/// --------------------
class AuthState {

  const AuthState({
    this.user,
    this.isLoading = false,
    this.error,
    this.isAuthenticated = false,
  });
  final UserModel? user;
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;

  AuthState copyWith({
    UserModel? user,
    bool? isLoading,
    String? error,
    bool? isAuthenticated,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

/// --------------------
/// AUTH NOTIFIER
/// --------------------
class AuthNotifier extends StateNotifier<AuthState> {

  AuthNotifier(this._supabase) : super(const AuthState());
  final SupabaseClient _supabase;

  /// 🔐 SIGN IN
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Login failed',
        );
        return false;
      }

      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: UserModel(
          id: response.user!.id,
          email: response.user!.email ?? '',
          role: 'customer',
          createdAt: DateTime.now(),
        ),
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  /// 🆕 SIGN UP
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': fullName,
          'role': 'customer',
        },
      );

      if (response.user == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Registration failed',
        );
        return false;
      }

      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: UserModel(
          id: response.user!.id,
          email: response.user!.email ?? '',
          role: 'customer',
          createdAt: DateTime.now(),
        ),
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  /// ❌ CLEAR ERROR
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// 🚪 SIGN OUT
  Future<void> signOut() async {
    await _supabase.auth.signOut();
    state = const AuthState();
  }
}

/// --------------------
/// PROVIDERS
/// --------------------
final authProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(Supabase.instance.client);
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isAuthenticated;
});

final isAdminProvider = Provider<bool>((ref) {
  final user = ref.watch(authProvider).user;
  return user?.role == 'admin';
});
