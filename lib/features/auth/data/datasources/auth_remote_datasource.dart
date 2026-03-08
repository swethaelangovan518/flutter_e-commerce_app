import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ecommerce_app/core/error/exceptions.dart' as core_ex;
import 'package:ecommerce_app/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signIn({required String email, required String password});
  Future<UserModel> signUp({required String email, required String password, required String fullName});
  Future<void> signOut();
  Future<UserModel> getCurrentUser();
  Future<bool> isAuthenticated();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({required this.supabaseClient});
  final SupabaseClient supabaseClient;

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw core_ex.AuthException('Login failed');
      }

      final profile = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', response.user!.id)
          .single();

      return UserModel.fromJson(profile);
    } on core_ex.AuthException catch (e) {
      throw core_ex.AuthException(e.message);
    } catch (e) {
      throw core_ex.ServerException('Failed to sign in: $e');
    }
  }

  @override
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': fullName,
          'role': 'customer',
        },
      );

      if (response.user == null) {
        throw core_ex.AuthException('Registration failed');
      }

      await Future.delayed(const Duration(milliseconds: 500));

      final profile = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', response.user!.id)
          .single();

      return UserModel.fromJson(profile);
    } on core_ex.AuthException catch (e) {
      throw core_ex.AuthException(e.message);
    } catch (e) {
      throw core_ex.ServerException('Failed to sign up: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await supabaseClient.auth.signOut();
    } catch (e) {
      throw core_ex.ServerException('Failed to sign out: $e');
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final user = supabaseClient.auth.currentUser;

      if (user == null) {
        throw core_ex.AuthException('No user logged in');
      }

      final profile = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();

      return UserModel.fromJson(profile);
    } catch (e) {
      throw core_ex.ServerException('Failed to get current user: $e');
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    try {
      final session = supabaseClient.auth.currentSession;
      return session != null;
    } catch (e) {
      return false;
    }
  }
}