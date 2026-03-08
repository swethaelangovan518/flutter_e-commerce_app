import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ecommerce_app/config/router/app_router.dart'; // ✅ Import your router

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // ✅ Initialize Hive
    await Hive.initFlutter();

    // ✅ Initialize Supabase
    await Supabase.initialize(
      url: 'https://ityfmuvnsmuybxcavotu.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Iml0eWZtdXZuc211eWJ4Y2F2b3R1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk4MzE1MDcsImV4cCI6MjA4NTQwNzUwN30.DyCttKLSzCpQNtIJHqmS4Kplitn4RDGgiOsz9lnxYDY',
    );
  } catch (e) {
    debugPrint('Initialization error: $e');
  }

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget { // ✅ Changed to ConsumerWidget
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) { // ✅ Added WidgetRef
    final router = ref.watch(routerProvider); // ✅ Watch the routerProvider
    
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Ecommerce App',
      routerConfig: router, // ✅ Use the router from provider
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
    );
  }
}