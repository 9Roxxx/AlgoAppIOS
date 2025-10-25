import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/shop_provider.dart';
import '../providers/profile_provider.dart';
import '../widgets/product_card.dart';
import '../models/product.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final shopProvider = context.read<ShopProvider>();
      shopProvider.loadCategories();
      shopProvider.loadProducts(refresh: true);
    });
  }

  Future<void> _handlePurchase(Product product) async {
    final shopProvider = context.read<ShopProvider>();
    final profileProvider = context.read<ProfileProvider>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Подтверждение покупки'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Купить ${product.name}?'),
            const SizedBox(height: 8),
            Text('Цена: ${product.price} AC'),
            const SizedBox(height: 4),
            Text('Ваш баланс: ${profileProvider.balance ?? 0} AC'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Купить'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final result = await shopProvider.purchaseProduct(product.id, 1);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result.message),
            backgroundColor: result.success ? Colors.green : Colors.red,
          ),
        );

        if (result.success && result.newBalance != null) {
          profileProvider.updateBalance(result.newBalance!);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final shopProvider = context.watch<ShopProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Магазин'),
      ),
      body: Column(
        children: [
          // Категории
          if (shopProvider.categories.isNotEmpty)
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: shopProvider.categories.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    // "Все" категория
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: const Text('Все'),
                        selected: shopProvider.selectedCategoryId == null,
                        onSelected: (_) => shopProvider.selectCategory(null),
                      ),
                    );
                  }

                  final category = shopProvider.categories[index - 1];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category.name),
                      selected: shopProvider.selectedCategoryId == category.id,
                      onSelected: (_) => shopProvider.selectCategory(category.id),
                    ),
                  );
                },
              ),
            ),

          // Товары
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => shopProvider.loadProducts(refresh: true),
              child: shopProvider.isLoadingProducts &&
                      shopProvider.products.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : shopProvider.products.isEmpty
                      ? const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.shopping_bag_outlined,
                                  size: 64, color: Colors.grey),
                              SizedBox(height: 16),
                              Text(
                                'Товары не найдены',
                                style: TextStyle(
                                    fontSize: 18, color: Colors.grey),
                              ),
                            ],
                          ),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.all(16),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.7,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: shopProvider.products.length,
                          itemBuilder: (context, index) {
                            final product = shopProvider.products[index];
                            return ProductCard(
                              product: product,
                              onPurchase: () => _handlePurchase(product),
                            );
                          },
                        ),
            ),
          ),
        ],
      ),
    );
  }
}

