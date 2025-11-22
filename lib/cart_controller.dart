import 'package:flutter/material.dart';

import 'data/restaurants.dart';

class CartProvider extends InheritedNotifier<CartController> {
  const CartProvider({
    super.key,
    required CartController controller,
    required Widget child,
  }) : super(notifier: controller, child: child);

  static CartController of(BuildContext context) {
    final CartProvider? provider =
        context.dependOnInheritedWidgetOfExactType<CartProvider>();
    assert(provider != null, 'CartProvider not found in widget tree');
    return provider!.notifier!;
  }

  @override
  bool updateShouldNotify(CartProvider oldWidget) =>
      oldWidget.notifier != notifier;
}

class CartController extends ChangeNotifier {
  final Map<MenuItem, int> _items = <MenuItem, int>{};

  List<CartEntry> get entries =>
      _items.entries.map((e) => CartEntry(item: e.key, quantity: e.value)).toList();

  bool get isEmpty => _items.isEmpty;

  int get totalItems =>
      _items.values.fold<int>(0, (previousValue, element) => previousValue + element);

  double get totalAmount => _items.entries.fold<double>(
        0,
        (total, entry) => total + (entry.key.price * entry.value),
      );

  bool contains(MenuItem item) => _items.containsKey(item);

  int getQuantity(MenuItem item) => _items[item] ?? 0;

  void add(MenuItem item) {
    _items.update(item, (value) => value + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void remove(MenuItem item) {
    if (!_items.containsKey(item)) return;
    final current = _items[item]!;
    if (current <= 1) {
      _items.remove(item);
    } else {
      _items[item] = current - 1;
    }
    notifyListeners();
  }

  void toggleItem(MenuItem item) {
    if (contains(item)) {
      _items.remove(item);
    } else {
      _items[item] = 1;
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  static CartController of(BuildContext context) => CartProvider.of(context);
}

@immutable
class CartEntry {
  const CartEntry({required this.item, required this.quantity});

  final MenuItem item;
  final int quantity;
}

