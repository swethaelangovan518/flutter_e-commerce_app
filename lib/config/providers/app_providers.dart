import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ecommerce_app/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

// Supabase client provider
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

// Cart repository provider
final cartRepositoryProvider = Provider<CartRepository>((ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return CartRepositoryImpl(supabaseClient: supabaseClient);
});