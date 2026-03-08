import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/login_page.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/register_page.dart';
import 'package:ecommerce_app/features/products/presentation/pages/product_list_page.dart';
import 'package:ecommerce_app/features/products/presentation/pages/product_detail_page.dart';
import 'package:ecommerce_app/features/products/presentation/pages/product_form_page.dart';
import 'package:ecommerce_app/features/cart/presentation/pages/cart_page.dart';
import 'package:ecommerce_app/features/checkout/presentation/pages/checkout_page.dart';
import 'package:ecommerce_app/features/auth/presentation/providers/auth_provider.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isAuthenticated = authState.isAuthenticated;
      final isAuthPage =
          state.matchedLocation == '/login' || state.matchedLocation == '/register';

      if (!isAuthenticated && !isAuthPage) {
        return '/login';
      }

      if (isAuthenticated && isAuthPage) {
        return '/products';
      }

      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: '/login',
        name: 'login',
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const RegisterPage(),
        ),
      ),

      // Product Routes
      GoRoute(
        path: '/products',
        name: 'products',
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const ProductListPage(),
        ),
      ),
      GoRoute(
        path: '/products/new',
        name: 'product-new',
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const ProductFormPage(),
        ),
      ),
      GoRoute(
        path: '/products/:id',
        name: 'product-detail',
        pageBuilder: (context, state) {
          final productId = state.pathParameters['id']!;
          return buildPageWithDefaultTransition(
            context: context,
            state: state,
            child: ProductDetailPage(productId: productId),
          );
        },
      ),
      GoRoute(
        path: '/products/:id/edit',
        name: 'product-edit',
        pageBuilder: (context, state) {
          final productId = state.pathParameters['id']!;
          return buildPageWithDefaultTransition(
            context: context,
            state: state,
            child: ProductFormPage(productId: productId),
          );
        },
      ),

      // Cart Route
      GoRoute(
        path: '/cart',
        name: 'cart',
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const CartPage(),
        ),
      ),

      // Checkout Routes
      GoRoute(
        path: '/checkout',
        name: 'checkout',
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const CheckoutPage(),
        ),
      ),
      GoRoute(
        path: '/checkout/success',
        name: 'checkout-success',
        pageBuilder: (context, state) => buildPageWithDefaultTransition(
          context: context,
          state: state,
          child: const OrderSuccessPage(),
        ),
      ),
    ],

    // Error page
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('Page not found', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(state.error?.toString() ?? 'Unknown error',
                style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => context.go('/products'),
              icon: const Icon(Icons.home),
              label: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
});

CustomTransitionPage buildPageWithDefaultTransition({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
        child: child,
      );
    },
  );
}