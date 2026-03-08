import 'package:flutter/material.dart';
import 'package:ecommerce_app/features/products/domain/entities/product.dart';
import 'package:ecommerce_app/features/products/presentation/widgets/product_card.dart';

class ProductGrid extends StatelessWidget {

  const ProductGrid({
    required this.products, super.key,
    this.isLoading = false,
    this.errorMessage,
    this.onRetry,
    this.scrollController,
    this.showAddToCart = false,
  });
  final List<Product> products;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final ScrollController? scrollController;
  final bool showAddToCart;

  @override
  Widget build(BuildContext context) {
    if (isLoading && products.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (errorMessage != null && products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              errorMessage!,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ],
        ),
      );
    }

    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No products found',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search or filters',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[500],
                  ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: products.length + (isLoading ? 2 : 0),
      itemBuilder: (context, index) {
        if (index >= products.length) {
          // Loading indicator at the bottom
          return const Card(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return ProductCard(
          product: products[index],
          showAddToCart: showAddToCart,
        );
      },
    );
  }
}

// Alternative: Responsive Grid (adapts to screen size)
class ResponsiveProductGrid extends StatelessWidget {

  const ResponsiveProductGrid({
    required this.products, super.key,
    this.isLoading = false,
    this.errorMessage,
    this.onRetry,
    this.scrollController,
    this.showAddToCart = false,
  });
  final List<Product> products;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final ScrollController? scrollController;
  final bool showAddToCart;

  // ignore: unused_element
  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 4;
    if (width > 800) return 3;
    if (width > 600) return 2;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return ProductGrid(
      products: products,
      isLoading: isLoading,
      errorMessage: errorMessage,
      onRetry: onRetry,
      scrollController: scrollController,
      showAddToCart: showAddToCart,
    );
  }
}