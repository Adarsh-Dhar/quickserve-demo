import 'package:flutter/material.dart';

import '../cart_controller.dart';
import '../cart_page.dart';
import '../main.dart';

class GlobalFooterNav extends StatelessWidget {
  const GlobalFooterNav({
    super.key,
    this.isOnHomePage = false,
    this.isOnCartPage = false,
  });

  final bool isOnHomePage;
  final bool isOnCartPage;

  @override
  Widget build(BuildContext context) {
    final cart = CartController.of(context);

    return AnimatedBuilder(
      animation: cart,
      builder: (context, _) {
        final totalItems = cart.totalItems;

        return SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey.shade200),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: isOnHomePage
                      ? ElevatedButton.icon(
                          onPressed: null,
                          icon: const Icon(Icons.home_filled),
                          label: const Text('Home'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: QuickServeHome.brandBrown,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        )
                      : OutlinedButton.icon(
                          onPressed: () {
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (_) => const QuickServeHome(),
                              ),
                              (_) => false,
                            );
                          },
                          icon: const Icon(Icons.home_filled),
                          label: const Text('Home'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: QuickServeHome.brandBrown,
                            side: BorderSide(
                              color: QuickServeHome.brandBrown.withOpacity(0.4),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: isOnCartPage
                      ? ElevatedButton.icon(
                          onPressed: null,
                          icon: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              const Icon(Icons.shopping_cart),
                              if (totalItems > 0)
                                Positioned(
                                  right: -10,
                                  top: -10,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text(
                                      totalItems.toString(),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: QuickServeHome.brandBrown,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          label: const Text('Cart'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: QuickServeHome.brandBrown,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        )
                      : OutlinedButton.icon(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const CartPage(),
                              ),
                            );
                          },
                          icon: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              const Icon(Icons.shopping_cart),
                              if (totalItems > 0)
                                Positioned(
                                  right: -10,
                                  top: -10,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text(
                                      totalItems.toString(),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: QuickServeHome.brandBrown,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          label: const Text('Cart'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: QuickServeHome.brandBrown,
                            side: BorderSide(
                              color: QuickServeHome.brandBrown.withOpacity(0.4),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

