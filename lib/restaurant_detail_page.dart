import 'package:flutter/material.dart';

import 'cart_controller.dart';
import 'data/restaurants.dart';
import 'main.dart';
import 'widgets/global_fabs.dart';

class RestaurantDetailPage extends StatefulWidget {
  const RestaurantDetailPage({super.key, required this.restaurant});

  final Restaurant restaurant;

  static Route<void> routeFor(Restaurant restaurant) {
    return MaterialPageRoute<void>(
      builder: (_) => RestaurantDetailPage(restaurant: restaurant),
    );
  }

  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = null;
  }

  @override
  Widget build(BuildContext context) {
    final categories = widget.restaurant.menuCategories;
    final hasMenu = categories.isNotEmpty;

    final filteredCategories = hasMenu
        ? categories
            .where(
              (c) => _selectedCategory == null || c.name == _selectedCategory,
            )
            .toList()
        : const <MenuCategory>[];

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const GlobalFooterNav(),
      appBar: AppBar(
        backgroundColor: QuickServeHome.brandBrown,
        foregroundColor: Colors.white,
        title: Text(widget.restaurant.name),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _StatusChip(
              isOpen: widget.restaurant.isOpen,
              text: widget.restaurant.isOpen ? 'Open' : 'Closed',
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32)
            .copyWith(bottom: 140),
        children: [
          _HeroCard(restaurant: widget.restaurant),
          const SizedBox(height: 24),
          if (hasMenu) ...[
            _CategoriesWrap(
              categories: categories,
              selectedCategory: _selectedCategory,
              onCategorySelected: (value) {
                setState(() => _selectedCategory = value);
              },
            ),
            const SizedBox(height: 24),
            for (final category in filteredCategories) ...[
              _MenuCategorySection(category: category),
              const SizedBox(height: 32),
            ],
          ] else
            _EmptyMenuState(scheduleText: widget.restaurant.scheduleText),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.restaurant});

  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            restaurant.name,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _RatingPill(rating: restaurant.rating),
              const SizedBox(width: 12),
              Text(
                restaurant.cuisinesSummary,
                style: textTheme.bodyMedium?.copyWith(color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            restaurant.availabilityLabel,
            style: textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            restaurant.scheduleText,
            style: textTheme.bodyMedium?.copyWith(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class _CategoriesWrap extends StatelessWidget {
  const _CategoriesWrap({
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final List<MenuCategory> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Categories',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _CategoryChip(
              label: 'All',
              count: categories.fold<int>(0, (sum, c) => sum + c.itemCount),
              isSelected: selectedCategory == null,
              onTap: () => onCategorySelected(null),
            ),
            ...categories.map(
              (category) => _CategoryChip(
                label: category.name,
                count: category.itemCount,
                isSelected: selectedCategory == category.name,
                onTap: () => onCategorySelected(
                  selectedCategory == category.name ? null : category.name,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? QuickServeHome.brandBrown.withOpacity(0.1)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isSelected
                ? QuickServeHome.brandBrown
                : Colors.grey.shade300,
          ),
        ),
        child: Text(
          '$label ($count)',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isSelected ? QuickServeHome.brandBrown : Colors.black87,
          ),
        ),
      ),
    );
  }
}

class _MenuCategorySection extends StatelessWidget {
  const _MenuCategorySection({required this.category});

  final MenuCategory category;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category.name,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '(${category.itemCount} items)',
          style: textTheme.bodyMedium?.copyWith(color: Colors.black54),
        ),
        const SizedBox(height: 16),
        ...category.items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _MenuItemCard(item: item),
          ),
        ),
      ],
    );
  }
}

class _MenuItemCard extends StatelessWidget {
  const _MenuItemCard({required this.item});

  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.name,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            item.description,
            style: textTheme.bodyMedium?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                '₹${item.price.toStringAsFixed(2)}',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: QuickServeHome.brandBrown,
                ),
              ),
              const Spacer(),
              _AddToCartButton(item: item),
            ],
          ),
        ],
      ),
    );
  }
}

class _AddToCartButton extends StatelessWidget {
  const _AddToCartButton({required this.item});

  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    final cart = CartController.of(context);
    return AnimatedBuilder(
      animation: cart,
      builder: (context, _) {
        final isInCart = cart.contains(item);
        return FilledButton(
          onPressed: () {
            cart.toggleItem(item);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  isInCart
                      ? '${item.name} removed from cart'
                      : '${item.name} added to cart',
                ),
              ),
            );
          },
          style: FilledButton.styleFrom(
            backgroundColor:
                isInCart ? Colors.white : QuickServeHome.brandBrown,
            foregroundColor:
                isInCart ? QuickServeHome.brandBrown : Colors.white,
            side: const BorderSide(
              color: QuickServeHome.brandBrown,
              width: 1.4,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          child: Text(isInCart ? 'Remove' : 'Add to Cart'),
        );
      },
    );
  }
}

class _RatingPill extends StatelessWidget {
  const _RatingPill({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, size: 16, color: Colors.orange),
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.isOpen, required this.text});

  final bool isOpen;
  final String text;

  @override
  Widget build(BuildContext context) {
    final color = isOpen ? Colors.green : Colors.red;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _EmptyMenuState extends StatelessWidget {
  const _EmptyMenuState({required this.scheduleText});

  final String scheduleText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Menu coming soon',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please check back during operating hours ($scheduleText).',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.black54,
                ),
          ),
        ],
      ),
    );
  }
}

