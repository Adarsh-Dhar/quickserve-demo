import 'package:flutter/material.dart';

@immutable
class MenuItem {
  const MenuItem({
    required this.name,
    required this.description,
    required this.price,
  });

  final String name;
  final String description;
  final double price;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MenuItem &&
        other.name == name &&
        other.description == description &&
        other.price == price;
  }

  @override
  int get hashCode => Object.hash(name, description, price);
}

@immutable
class MenuCategory {
  const MenuCategory({
    required this.name,
    required this.items,
  });

  final String name;
  final List<MenuItem> items;

  int get itemCount => items.length;
}

@immutable
class Restaurant {
  const Restaurant({
    required this.name,
    required this.rating,
    required this.cuisinesSummary,
    required this.itemsCount,
    required this.categoriesCount,
    required this.isOpen,
    required this.scheduleText,
    this.menuCategories = const [],
  });

  final String name;
  final double rating;
  final String cuisinesSummary;
  final int itemsCount;
  final int categoriesCount;
  final bool isOpen;
  final String scheduleText;
  final List<MenuCategory> menuCategories;

  String get availabilityLabel =>
      '$itemsCount available items • $categoriesCount categories';

  bool get hasMenu => menuCategories.isNotEmpty;
}

const List<Restaurant> restaurantsList = [
  Restaurant(
    name: 'Pizza Den',
    rating: 4.4,
    cuisinesSummary: 'Pizza (Veg), Pizza (Non-Veg), Stromboli +26 more',
    itemsCount: 276,
    categoriesCount: 29,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
    menuCategories: pizzaDenMenu,
  ),
  Restaurant(
    name: 'ABI\'S Kitchen',
    rating: 3.9,
    cuisinesSummary: 'Noodles, Soup, Rice +15 more',
    itemsCount: 159,
    categoriesCount: 18,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
    menuCategories: abisKitchenMenu,
  ),
  Restaurant(
    name: 'Gokul Pure Veg',
    rating: 4.2,
    cuisinesSummary: 'South Indian, Soup, Poori Sabji +13 more',
    itemsCount: 187,
    categoriesCount: 16,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
    menuCategories: gokulPureVegMenu,
  ),
  Restaurant(
    name: 'Daawat',
    rating: 3.9,
    cuisinesSummary: 'Soup, Tandoori, Starter (Veg) +8 more',
    itemsCount: 118,
    categoriesCount: 11,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
    menuCategories: daawatMenu,
  ),
  Restaurant(
    name: 'Chhote Nawab',
    rating: 4.3,
    cuisinesSummary:
        'Soup (Veg), Soup (Non-Veg), Starter (Veg) +18 more',
    itemsCount: 307,
    categoriesCount: 21,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
    menuCategories: chhoteNawabMenu,
  ),
  Restaurant(
    name: 'Zum Zum',
    rating: 3.7,
    cuisinesSummary: 'Biryani, Twister, Sandwich +9 more',
    itemsCount: 90,
    categoriesCount: 12,
    isOpen: false,
    scheduleText: 'Opens at 5:00 PM',
    menuCategories: zumZumMenu,
  ),
  Restaurant(
    name: 'Renuka',
    rating: 4.0,
    cuisinesSummary: 'Dosa, Soup, Salad +14 more',
    itemsCount: 251,
    categoriesCount: 17,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
    menuCategories: renukaMenu,
  ),
  Restaurant(
    name: 'Paapi Pet',
    rating: 4.4,
    cuisinesSummary:
        'Chinese Non-Veg Starter, Chinese Veg Starter, Tandoori Non-Veg Starters +14 more',
    itemsCount: 178,
    categoriesCount: 17,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
    menuCategories: paapiPetMenu,
  ),
  Restaurant(
    name: 'Zaiqua',
    rating: 3.9,
    cuisinesSummary: 'Breads, Biryani, Shawarma +13 more',
    itemsCount: 141,
    categoriesCount: 16,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
    menuCategories: zaiquaMenu,
  ),
  Restaurant(
    name: 'Paapi Pet 3.0',
    rating: 4.0,
    cuisinesSummary: 'MANDI, SOUP : VEG, SOUP : NON VEG +17 more',
    itemsCount: 220,
    categoriesCount: 20,
    isOpen: false,
    scheduleText: 'Closed for today',
    menuCategories: paapiPetThreeMenu,
  ),
];

const List<MenuCategory> pizzaDenMenu = [
  MenuCategory(
    name: 'Pizza (Veg)',
    items: [
      MenuItem(
        name: '4 Cheese Pizza',
        description: 'Four cheeses blend on crispy pizza crust.',
        price: 240,
      ),
      MenuItem(
        name: 'Achari Paneer Pizza',
        description: 'Spicy Indian pizza with tangy pickled paneer topping.',
        price: 280,
      ),
      MenuItem(
        name: 'BBQ Paneer Pizza',
        description: 'Paneer and BBQ sauce on a crispy pizza crust.',
        price: 240,
      ),
      MenuItem(
        name: 'Chatpata Paneer Pizza',
        description: 'Spicy paneer toppings on a fusion pizza.',
        price: 250,
      ),
      MenuItem(
        name: 'Corn Pizza',
        description: 'Delicious pizza topped with sweet corn kernels.',
        price: 220,
      ),
      MenuItem(
        name: 'Double Cheese Pizza',
        description: 'Cheesy pizza loaded with two types of cheese.',
        price: 220,
      ),
      MenuItem(
        name: 'IND Tandoori Paneer Pizza',
        description: 'Tandoori-spiced paneer on crispy pizza crust.',
        price: 280,
      ),
      MenuItem(
        name: 'Kadhai Paneer Pizza',
        description: 'Spicy paneer and bell pepper pizza with Indian flavors.',
        price: 290,
      ),
      MenuItem(
        name: 'New York Tomato Basil Pizza',
        description: 'Classic thin-crust pizza with fresh tomato and basil toppings.',
        price: 210,
      ),
      MenuItem(
        name: 'Paneer Makhni Pizza',
        description: 'Indian fusion pizza with paneer in creamy tomato sauce.',
        price: 310,
      ),
      MenuItem(
        name: 'Paneer Peri Peri Pizza',
        description: 'Spicy Indian pizza with paneer and peri peri sauce.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Crunchy Pizza',
        description: 'Crispy vegetarian pizza with assorted crunchy vegetables.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Delight Pizza',
        description: 'Vegetarian pizza loaded with colorful veggies and cheese.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Mexican Pizza',
        description: 'Vegetarian pizza with Mexican flavors on a crispy crust.',
        price: 240,
      ),
      MenuItem(
        name: 'Veggie Supreme Pizza',
        description: 'Delicious vegetarian pizza loaded with assorted fresh vegetables.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Pizza (Non-Veg)',
    items: [
      MenuItem(
        name: 'Achari Chicken Pizza',
        description: 'Spicy chicken pizza with tangy pickle flavors.',
        price: 340,
      ),
      MenuItem(
        name: 'BBQ Chicken Pizza',
        description: 'Savory pizza with BBQ chicken, cheese, and tangy sauce.',
        price: 340,
      ),
      MenuItem(
        name: 'Chicken Keema Pizza',
        description: 'Spiced chicken mince topping on a crispy pizza base.',
        price: 400,
      ),
      MenuItem(
        name: 'Chicken Lajawaab Pizza',
        description: 'Delicious chicken pizza with a variety of toppings.',
        price: 410,
      ),
      MenuItem(
        name: 'Chicken Lovers Pizza',
        description: 'Delicious pizza with chicken toppings.',
        price: 460,
      ),
      MenuItem(
        name: 'Chicken Makhni Pizza',
        description: 'Butter chicken topping on a crispy pizza crust.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Peproni Pizza',
        description: 'Spicy chicken and pepperoni on a cheesy pizza crust.',
        price: 360,
      ),
      MenuItem(
        name: 'Firey Chicken Pizza',
        description: 'Spicy chicken pizza with a kick of heat.',
        price: 290,
      ),
      MenuItem(
        name: 'Indian Tandoori Chicken Pizza',
        description: 'Spicy tandoori chicken on a crispy pizza crust.',
        price: 380,
      ),
      MenuItem(
        name: 'Kadhai Chicken Pizza',
        description: 'Spicy chicken pizza with Indian flavors.',
        price: 340,
      ),
      MenuItem(
        name: 'Peri Peri Chicken Pizza',
        description: 'Spicy chicken pizza with peri peri sauce.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Stromboli',
    items: [
      MenuItem(
        name: 'Chicken Stromboli',
        description: 'Stuffed baked bread with chicken, cheese, and vegetables.',
        price: 440,
      ),
      MenuItem(
        name: 'Kebab Stromboli',
        description: 'Flavorful kebab filling wrapped in baked stromboli dough.',
        price: 450,
      ),
      MenuItem(
        name: 'Veg Stromboli',
        description: 'Vegetarian Stromboli filled with veggies and cheese.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Burger',
    items: [
      MenuItem(
        name: 'Chicken Cheese Burger',
        description: 'Succulent chicken patty with melted cheese in a burger bun.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Crisper Burger',
        description: 'Crispy chicken patty on a burger bun with toppings.',
        price: 280,
      ),
      MenuItem(
        name: 'Double Chicken Burger',
        description: 'Double the chicken, double the flavor in a burger.',
        price: 260,
      ),
      MenuItem(
        name: 'Mexican Chicken Cheese Burger',
        description: 'Spicy chicken patty with melted cheese in a burger.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Cheese Burger',
        description: 'Vegetarian burger with paneer cheese patty and flavorful toppings.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Burger',
        description: 'Plant-based patty with veggies, served in a bun.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Mexican Cheese Burger',
        description: 'Vegetarian burger with Mexican flavors and cheese.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Sandwich (Veg)',
    items: [
      MenuItem(
        name: 'Corn Spinach Open Sandwich',
        description: 'Open-faced sandwich with creamy corn and spinach topping.',
        price: 220,
      ),
      MenuItem(
        name: 'Grilled Veg Sandwich',
        description: 'Delicious grilled vegetable medley on toasted bread.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Tikka Sandwich',
        description: 'Grilled paneer with Indian spices in sandwich.',
        price: 230,
      ),
      MenuItem(
        name: 'Potato Masala Sandwich',
        description: 'Spiced potato filling in sandwich.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Club Sandwich',
        description: 'Layered sandwich with grilled vegetables, cheese, and tangy aioli.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Sandwich (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Club Sandwich',
        description: 'Classic sandwich with grilled chicken, bacon, lettuce, and tomato.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Tikka Sandwich',
        description: 'Grilled chicken in sandwich with Indian spices and chutney.',
        price: 290,
      ),
      MenuItem(
        name: 'Grilled Chicken Sandwich',
        description: 'Juicy grilled chicken on toasted bread with fresh toppings.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Garlic Breads',
    items: [
      MenuItem(
        name: 'Cheese Garlic Bread Sticks',
        description: 'Garlicky breadsticks with gooey cheese topping.',
        price: 200,
      ),
      MenuItem(
        name: 'Garlic Cheese Mania',
        description: 'Cheesy garlic breadsticks with a garlicky, cheesy dipping sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Non-Veg Stuff Garlic Bread',
        description: 'Garlicky bread loaded with flavorful non-veg toppings.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Stuff Garlic Bread',
        description: 'Garlic bread stuffed with flavorful vegetarian ingredients.',
        price: 240,
      ),
    ],
  ),
  MenuCategory(
    name: 'Soup',
    items: [
      MenuItem(
        name: 'Chicken Choice of Cream Soup',
        description: 'Creamy chicken soup with choice of toppings and seasonings.',
        price: 180,
      ),
      MenuItem(
        name: 'Chicken Choice of Minestrone Soup',
        description: 'Satisfying chicken with hearty minestrone soup.',
        price: 180,
      ),
      MenuItem(
        name: 'Non-Veg Hot & Sour Soup',
        description: 'Spicy soup with meat, vegetables, and tangy flavors.',
        price: 190,
      ),
      MenuItem(
        name: 'Non-Veg Lemon Coriander Soup',
        description: 'Savory lemony soup with chicken and fresh coriander.',
        price: 190,
      ),
      MenuItem(
        name: 'Non-Veg Lung Fung Soup',
        description: 'Savory soup with chicken, mushrooms, and vegetables.',
        price: 190,
      ),
      MenuItem(
        name: 'Non-Veg Manchow Soup',
        description: 'Spicy Chinese soup with mixed meat and vegetables.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Choice of Cream Soup',
        description: 'Creamy vegetable soup with a luxurious texture.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg Choice of Minestrone Soup',
        description: 'Hearty vegetable soup with beans, pasta, and herbs.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg Hot & Sour Soup',
        description: 'Spicy vegetarian soup with tangy flavors.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Lemon Coriander Soup',
        description: 'Refreshing veg soup with zesty lemon and fresh coriander.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Lung Fung Soup',
        description: 'Vegetarian soup with assorted mushrooms and crispy noodles.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Manchow Soup',
        description: 'Spicy vegetable soup with crispy noodles.',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Salad',
    items: [
      MenuItem(
        name: 'Caesar Salad Chicken',
        description: 'Classic Caesar salad with grilled chicken.',
        price: 260,
      ),
      MenuItem(
        name: 'Caesar Salad Veg.',
        description:
            'Classic Caesar salad with crisp lettuce, croutons, and vegetarian dressing.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Hawalian Salad',
        description: 'Refreshing salad with grilled chicken, pineapple, and coconut.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Tikka Salad',
        description: 'Grilled chicken on mixed greens with Indian spices.',
        price: 270,
      ),
      MenuItem(
        name: 'Greek Salad',
        description: 'Fresh mix of tomatoes, cucumbers, olives, feta cheese.',
        price: 230,
      ),
      MenuItem(
        name: 'Non-Veg Russian Salad',
        description: 'Creamy salad with chicken, ham, and vegetables.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Tikka Salad',
        description: 'Grilled paneer with fresh vegetables and Indian spices.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Russian Salad',
        description: 'Creamy vegetable salad with a hint of tanginess.',
        price: 230,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Starter (Veg)',
    items: [
      MenuItem(
        name: 'Cheese Ball',
        description: 'Creamy cheese mixture rolled in crunchy nuts and herbs.',
        price: 280,
      ),
      MenuItem(
        name: 'Cheese French Fries',
        description: 'Crispy fries topped with gooey melted cheese.',
        price: 220,
      ),
      MenuItem(
        name: 'Corn Cheese Ball',
        description: 'Crispy corn and cheese bites, vegetarian-friendly.',
        price: 250,
      ),
      MenuItem(
        name: 'Crispy Fried Onion Rings',
        description: 'Crispy onion rings with a golden fried coating.',
        price: 230,
      ),
      MenuItem(
        name: 'French Fries',
        description: 'Crispy fried potato strips, perfect for snacking or sides.',
        price: 160,
      ),
      MenuItem(
        name: 'Herbs Dusted Cottage Cheese Finger',
        description: 'Crispy herb-coated cottage cheese strips, vegetarian-friendly.',
        price: 250,
      ),
      MenuItem(
        name: 'Nachos',
        description: 'Cheesy tortilla chips with toppings like salsa and guacamole.',
        price: 260,
      ),
      MenuItem(
        name: 'Peri Peri French Fries',
        description: 'Spicy fries with Peri Peri seasoning.',
        price: 190,
      ),
      MenuItem(
        name: 'Stuffed Fried Mushroom',
        description: 'Crispy mushroom filled with savory stuffing.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Cheese Chupa Rustam',
        description: 'Cheese-stuffed vegetarian appetizer with spicy sauce.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Starter (Non-Veg)',
    items: [
      MenuItem(
        name: 'Buffalo Wings',
        description: 'Spicy fried chicken wings with tangy buffalo sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Nugget',
        description: 'Crispy breaded chicken pieces, perfect for dipping sauces.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Popcorn',
        description: 'Crispy bite-sized chicken pieces, perfect for snacking.',
        price: 350,
      ),
      MenuItem(
        name: 'Crispy Fried Prawn',
        description: 'Crispy fried prawns with a golden, crunchy exterior.',
        price: 390,
      ),
      MenuItem(
        name: 'Crumb Fried Chicken',
        description: 'Crispy fried chicken with a flavorful crumb coating.',
        price: 310,
      ),
      MenuItem(
        name: 'Crumb Fried Fish',
        description: 'Crispy fish coated in seasoned breadcrumbs, fried to perfection.',
        price: 310,
      ),
      MenuItem(
        name: 'Fish & Chips',
        description: 'Crispy fried fish with chunky fries.',
        price: 300,
      ),
      MenuItem(
        name: 'Fish Finger',
        description: 'Crispy breaded fish strips, perfect for dipping sauces.',
        price: 300,
      ),
      MenuItem(
        name: 'Mexican Chicken Wings',
        description: 'Spicy chicken wings with Mexican flavors and seasonings.',
        price: 330,
      ),
      MenuItem(
        name: 'Peri Peri Wings',
        description: 'Spicy grilled chicken wings with Peri Peri sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Super Fried Chicken',
        description: 'Crispy fried chicken with a secret blend of spices.',
        price: 420,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Main Course (Veg)',
    items: [
      MenuItem(
        name: 'Cottage Cheese Steak With Cheesy Mushroom Sauce',
        description: 'Savory cottage cheese steak with cheesy mushroom sauce.',
        price: 390,
      ),
      MenuItem(
        name: 'Roasted Veg. Ficaci With Almond Rice',
        description: 'Roasted vegetables with almond rice, vegetarian and flavorful.',
        price: 300,
      ),
      MenuItem(
        name: 'Veg Au-Gratin',
        description: 'Cheesy vegetable bake topped with breadcrumbs.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg Stroganoff',
        description: 'Creamy mushroom and vegetable pasta dish.',
        price: 270,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Main Course (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Steak With Mash Potato And Sauteed Veggie',
        description: 'Tender chicken steak with creamy mash and fresh sautéed veggies.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken Stroganoff',
        description: 'Creamy chicken and mushroom in a savory sauce.',
        price: 360,
      ),
      MenuItem(
        name: 'Grilled Chicken Breast',
        description: 'Juicy grilled chicken breast with savory seasonings.',
        price: 340,
      ),
      MenuItem(
        name: 'Grilled Fish With Lemon Butter Sauce',
        description: 'Flaky fish with tangy lemon butter sauce.',
        price: 370,
      ),
      MenuItem(
        name: 'Grilled Prawn',
        description: 'Juicy prawns, grilled to perfection.',
        price: 420,
      ),
      MenuItem(
        name: 'Peri Peri Chicken With Herbs Rice',
        description: 'Spicy grilled chicken with flavorful herb-infused rice.',
        price: 320,
      ),
    ],
  ),
  MenuCategory(
    name: 'Sizzler',
    items: [
      MenuItem(
        name: 'Chicken BarBeque Sizzler',
        description: 'Sizzling chicken with tangy barbecue sauce and grilled vegetables.',
        price: 410,
      ),
      MenuItem(
        name: 'Chicken Sizzler',
        description: 'Sizzling chicken with veggies on a hot plate.',
        price: 410,
      ),
      MenuItem(
        name: 'Cottage Cheese Sizzler',
        description: 'Grilled cottage cheese with sizzling vegetables and savory sauce.',
        price: 390,
      ),
      MenuItem(
        name: 'Fish Sizzler',
        description: 'Sizzling fish with vegetables on a hot plate.',
        price: 400,
      ),
      MenuItem(
        name: 'Mexican Chicken Sizzler',
        description: 'Sizzling Mexican chicken with peppers, onions, and spices.',
        price: 430,
      ),
      MenuItem(
        name: 'Mushroom Sizzler',
        description: 'Sizzling mushrooms with vegetables on a hot plate.',
        price: 390,
      ),
      MenuItem(
        name: 'Prawn Sizzler',
        description: 'Sizzling prawns with vegetables on a hot plate.',
        price: 450,
      ),
      MenuItem(
        name: 'Veg Sizzler With Pineapple',
        description: 'Vegetarian sizzler with grilled pineapple for a sweet twist.',
        price: 330,
      ),
    ],
  ),
  MenuCategory(
    name: 'Pasta',
    items: [
      MenuItem(
        name: 'Chicken Pasta Bolognese',
        description: 'Savory chicken and pasta in rich Bolognese sauce.',
        price: 290,
      ),
      MenuItem(
        name: 'Non-Veg Cheese Grilled Pasta',
        description: 'Cheesy grilled pasta with non-veg ingredients.',
        price: 290,
      ),
      MenuItem(
        name: 'Non-Veg Creamy Pasta',
        description: 'Creamy pasta with non-veg ingredients like chicken or bacon.',
        price: 260,
      ),
      MenuItem(
        name: 'Non-Veg Lasagne Pasta',
        description: 'Rich, layered pasta with meat sauce and cheese.',
        price: 330,
      ),
      MenuItem(
        name: 'Non-Veg Pasta Ali-Olio',
        description: 'Spicy pasta with meat, garlic, and olive oil.',
        price: 270,
      ),
      MenuItem(
        name: 'Non-Veg Pasta Carbonara',
        description: 'Creamy pasta with bacon and eggs.',
        price: 290,
      ),
      MenuItem(
        name: 'Non-Veg Pasta in Al-Arabiatta Sauce',
        description: 'Spicy pasta with meat in Arabiatta sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Non-Veg Pasta in Alfredo Sauce',
        description: 'Creamy Alfredo pasta with non-veg protein.',
        price: 270,
      ),
      MenuItem(
        name: 'Non-Veg Pasta in Pesto Sauce',
        description: 'Creamy pesto pasta with non-veg protein.',
        price: 270,
      ),
      MenuItem(
        name: 'Non-Veg Pasta in Pink Sauce',
        description: 'Creamy pasta with chicken in tomato cream sauce.',
        price: 270,
      ),
      MenuItem(
        name: 'Non-Veg Pasta Napolita',
        description: 'Spicy tomato-based pasta with meat.',
        price: 290,
      ),
      MenuItem(
        name: 'Non-Veg Spicy Garlic Pasta',
        description: 'Spicy pasta with garlic, chicken, or prawns.',
        price: 260,
      ),
      MenuItem(
        name: 'Veg Cheese Grilled Pasta',
        description: 'Cheesy grilled pasta loaded with colorful veggies.',
        price: 250,
      ),
      MenuItem(
        name: 'Veg Creamy Pasta',
        description: 'Creamy pasta with mixed vegetables in a rich sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Lasagne Pasta',
        description: 'Layered pasta with vegetables and creamy sauce.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg Pasta Ali-olio',
        description: 'Vegetarian pasta with garlic-infused olive oil sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Pasta in Al-Arabiatta Sauce',
        description: 'Spicy tomato pasta with assorted vegetables.',
        price: 240,
      ),
      MenuItem(
        name: 'Veg Pasta in Alfredo Sauce',
        description: 'Creamy pasta with mixed vegetables in rich Alfredo sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Pasta in Pesto Sauce',
        description: 'Delicious vegetarian pasta with flavorful pesto sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Pasta in Pink Sauce',
        description: 'Creamy tomato sauce with mixed vegetables over pasta.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Pasta Napolita',
        description: 'Vegetarian pasta with tomato sauce, olives, and capers.',
        price: 250,
      ),
      MenuItem(
        name: 'Veg Spicy Garlic Pasta',
        description: 'Spicy garlic pasta with vegetables, no meat.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese Starter (Veg)',
    items: [
      MenuItem(
        name: 'Babycorn Salt & Pepper',
        description: 'Crispy babycorn tossed in salt & pepper seasoning.',
        price: 250,
      ),
      MenuItem(
        name: 'Chilly Paneer',
        description: 'Spicy Indian cottage cheese stir-fry with vegetables.',
        price: 280,
      ),
      MenuItem(
        name: 'Crispy Chilly Baby Corn',
        description: 'Spicy baby corn with crispy coating.',
        price: 250,
      ),
      MenuItem(
        name: 'Golden Fried Baby Corn',
        description: 'Crispy baby corn with golden fried coating.',
        price: 220,
      ),
      MenuItem(
        name: 'Honey Chilli Potato',
        description: 'Crispy potatoes tossed in sweet and spicy honey chili sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Mushroom Chilly',
        description: 'Spicy stir-fried mushrooms with a kick of heat.',
        price: 270,
      ),
      MenuItem(
        name: 'Mushroom Salt & Pepper',
        description: 'Crispy mushrooms seasoned with salt and pepper.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer 65',
        description: 'Spicy and crispy Indian paneer appetizer.',
        price: 280,
      ),
      MenuItem(
        name: 'Sweetcorn Salt & Pepper',
        description: 'Crispy sweetcorn tossed in seasoned salt and pepper.',
        price: 250,
      ),
      MenuItem(
        name: 'Vegetable Manchurian',
        description: 'Crispy veggie balls in tangy sauce.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese Starter (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Lollypop',
        description: 'Fried chicken drumettes with savory seasoning.',
        price: 350,
      ),
      MenuItem(
        name: 'Chicken Majestic',
        description: 'Spicy and flavorful marinated fried chicken dish.',
        price: 340,
      ),
      MenuItem(
        name: 'Chicken Manchurian',
        description: 'Crispy fried chicken in tangy Manchurian sauce.',
        price: 340,
      ),
      MenuItem(
        name: 'Chilly Chicken',
        description: 'Spicy fried chicken with peppers and onions.',
        price: 340,
      ),
      MenuItem(
        name: 'Chilly Fish',
        description: 'Spicy fried fish with chili peppers.',
        price: 290,
      ),
      MenuItem(
        name: 'Dragon Chicken',
        description: 'Spicy stir-fried chicken with Asian flavors.',
        price: 340,
      ),
      MenuItem(
        name: 'Drums Of Heaven',
        description: 'Crispy chicken wings in spicy sauce.',
        price: 350,
      ),
      MenuItem(
        name: 'Fish Salt & Pepper',
        description: 'Crispy fish seasoned with salt and pepper.',
        price: 290,
      ),
      MenuItem(
        name: 'Golden Fried Prawn',
        description: 'Crispy prawns lightly fried to golden perfection.',
        price: 470,
      ),
      MenuItem(
        name: 'Prawn Chilly',
        description: 'Spicy prawns stir-fried with chili peppers.',
        price: 470,
      ),
    ],
  ),
  MenuCategory(
    name: 'Noodles',
    items: [
      MenuItem(
        name: 'American Chop Suey Chicken',
        description: 'Savory chicken and pasta in flavorful American Chop Suey.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Chilly Garlic Noodles',
        description: 'Spicy stir-fried noodles with chicken, garlic, and chili.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Hakka Noodles',
        description: 'Stir-fried noodles with chicken, vegetables, and savory sauce.',
        price: 280,
      ),
      MenuItem(
        name: 'Egg Hakka Noodles',
        description: 'Stir-fried noodles with scrambled eggs and vegetables.',
        price: 240,
      ),
      MenuItem(
        name: 'Mix Hakka Noodles',
        description: 'Stir-fried noodles with veggies and protein.',
        price: 310,
      ),
      MenuItem(
        name: 'Veg Chilly Garlic Noodles',
        description: 'Spicy vegetable noodles with garlic flavor.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Chop Suey',
        description: 'Stir-fried mixed vegetables with crispy noodles.',
        price: 240,
      ),
      MenuItem(
        name: 'Veg Hakka Noodles',
        description: 'Stir-fried vegetarian noodles with crunchy veggies.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Momos',
    items: [
      MenuItem(
        name: 'Fried Chicken Momos',
        description: 'Crispy fried dumplings filled with flavorful chicken.',
        price: 250,
      ),
      MenuItem(
        name: 'Fried Paneer Momos',
        description: 'Crispy fried dumplings filled with paneer.',
        price: 220,
      ),
      MenuItem(
        name: 'Fried Veg Momos',
        description: 'Crispy fried vegetable dumplings.',
        price: 200,
      ),
      MenuItem(
        name: 'Pan Fried Chicken Momos',
        description: 'Crispy dumplings filled with seasoned chicken.',
        price: 250,
      ),
      MenuItem(
        name: 'Pan Fried Paneer Momos',
        description: 'Crispy paneer-filled dumplings, pan-fried to perfection.',
        price: 220,
      ),
      MenuItem(
        name: 'Pan Fried Veg Momos',
        description: 'Crispy vegetable dumplings with a savory filling.',
        price: 200,
      ),
      MenuItem(
        name: 'Steam Chicken Momos',
        description: 'Steamed chicken dumplings with flavorful filling.',
        price: 250,
      ),
      MenuItem(
        name: 'Steam Paneer Momos',
        description: 'Steamed dumplings with paneer filling, vegetarian.',
        price: 220,
      ),
      MenuItem(
        name: 'Steam Veg Momos',
        description: 'Steamed vegetable dumplings.',
        price: 200,
      ),
    ],
  ),
  MenuCategory(
    name: 'Fried Rice',
    items: [
      MenuItem(
        name: 'Chicken Chily Garlic Fried Rice',
        description: 'Spicy chicken and garlic fried rice with a kick.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Fried Rice',
        description: 'Savory fried rice with tender chicken pieces.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Szechuan Fried Rice',
        description: 'Spicy fried rice with chicken and Szechuan flavors.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Triple Szechuan Fried Rice',
        description: 'Spicy chicken stir-fried with Szechuan sauce and fried rice.',
        price: 300,
      ),
      MenuItem(
        name: 'Egg Fried Rice',
        description: 'Savory fried rice with scrambled eggs.',
        price: 240,
      ),
      MenuItem(
        name: 'Mix Fried Rice',
        description: 'Flavorful stir-fried rice with egg and chicken.',
        price: 310,
      ),
      MenuItem(
        name: 'Mushroom Fried Rice',
        description: 'Savory fried rice with flavorful mushrooms and vegetables.',
        price: 240,
      ),
      MenuItem(
        name: 'Veg Chilly Garlic Fried Rice',
        description: 'Spicy vegetarian fried rice with garlic and chili flavors.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Fried Rice',
        description: 'Vegetable-packed rice stir-fried to perfection.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Szechuan Fried Rice',
        description: 'Spicy stir-fried rice with vegetables and Szechuan sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Triple Szechuan Fried Rice',
        description: 'Spicy vegetarian fried rice with triple Szechuan flavors.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Veg)',
    items: [
      MenuItem(
        name: 'Cheesy Mushroom',
        description: 'Creamy mushrooms with gooey melted cheese.',
        price: 320,
      ),
      MenuItem(
        name: 'Malai Soya Chap',
        description: 'Creamy vegan soy chunks in a rich, spiced gravy.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Chatpata',
        description: 'Spicy Indian dish with paneer cheese and tangy flavors.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Lahori Tikka',
        description: 'Grilled paneer marinated in Lahori spices.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Lahsuni Tikka',
        description: 'Grilled paneer cubes marinated in garlic and spices.',
        price: 320,
      ),
      MenuItem(
        name: 'Paneer Malai Tikka',
        description: 'Grilled cottage cheese with creamy marinade.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Sizzling Tikka',
        description: 'Paneer cooked with aromatic spices on a sizzling platter.',
        price: 330,
      ),
      MenuItem(
        name: 'Tandoori Mushroom',
        description: 'Grilled spiced mushrooms with Indian flavors.',
        price: 290,
      ),
      MenuItem(
        name: 'Tandoori Soya Chap',
        description: 'Tandoori grilled soy protein with Indian spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Tandoori Veg Platter',
        description: 'Assorted veggies marinated in tandoori spices, grilled to perfection.',
        price: 370,
      ),
      MenuItem(
        name: 'Veg Seekh Kebab',
        description: 'Vegetarian skewers with minced veggies and spices.',
        price: 280,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Sizzling Tikka',
        description: 'Spicy grilled chicken served sizzling hot.',
        price: 440,
      ),
      MenuItem(
        name: 'Fish Tikka',
        description: 'Spicy grilled fish marinated in Indian spices.',
        price: 420,
      ),
      MenuItem(
        name: 'Murgh Achari Tikka',
        description: 'Spicy marinated chicken cooked in achari flavors.',
        price: 380,
      ),
      MenuItem(
        name: 'Murgh Afghani Kebab',
        description: 'Tender Afghan-style grilled chicken kebabs with aromatic spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Murgh Kalmi Kebab',
        description: 'Tender chicken marinated with aromatic spices, grilled to perfection.',
        price: 460,
      ),
      MenuItem(
        name: 'Murgh Malai Tikka',
        description: 'Tender chicken marinated in creamy yogurt and spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Murgh Peshawari Kebab',
        description: 'Tender chicken kebabs with aromatic spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Murgh Seekh Kebab',
        description: 'Spiced minced chicken skewers cooked in a tandoor.',
        price: 380,
      ),
      MenuItem(
        name: 'Murgh Tikka',
        description: 'Grilled marinated chicken pieces with Indian spices.',
        price: 380,
      ),
      MenuItem(
        name: 'Non-Veg Kebab Plater',
        description: 'Assorted grilled meats and veggies with flavorful spices.',
        price: 530,
      ),
      MenuItem(
        name: 'Sunheri Jhinga',
        description: 'Golden fried shrimp marinated in rich Indian spices.',
        price: 480,
      ),
      MenuItem(
        name: 'Tandoori Chicken',
        description: 'Spiced grilled chicken with yogurt marinade.',
        price: 290,
      ),
    ],
  ),
  MenuCategory(
    name: 'Main Course (Veg)',
    items: [
      MenuItem(
        name: 'Aloo Jeera',
        description: 'Potatoes cooked with cumin seeds, aromatic Indian side dish.',
        price: 240,
      ),
      MenuItem(
        name: 'Cheesy Angoori',
        description: 'Creamy cheese balls in rich tomato gravy.',
        price: 330,
      ),
      MenuItem(
        name: 'Gobi Adraki',
        description: 'Spicy cauliflower stir-fry with ginger.',
        price: 260,
      ),
      MenuItem(
        name: 'Kadhai Paneer',
        description: 'Spiced cottage cheese cooked in tomato-based gravy with bell peppers.',
        price: 300,
      ),
      MenuItem(
        name: 'Malai Kofta',
        description: 'Creamy vegetarian dumplings in rich tomato-based sauce.',
        price: 330,
      ),
      MenuItem(
        name: 'Mixed Veg',
        description: 'Assorted vegetables sautéed with aromatic spices.',
        price: 290,
      ),
      MenuItem(
        name: 'Mushroom Capsicum Masala',
        description: 'Sautéed mushrooms and bell peppers in flavorful masala sauce.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Butter Masala',
        description: 'Creamy tomato gravy with Indian cottage cheese cubes.',
        price: 320,
      ),
      MenuItem(
        name: 'Paneer Finger Masala',
        description: 'Crispy paneer fingers in a flavorful masala sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Paneer Hyderabadi',
        description: 'Creamy paneer in aromatic Hyderabadi spices.',
        price: 300,
      ),
      MenuItem(
        name: 'Paneer Lababdar',
        description: 'Creamy Indian cottage cheese in tomato-based gravy.',
        price: 320,
      ),
      MenuItem(
        name: 'Paneer Mini Ball Masala',
        description: 'Paneer balls in spicy masala sauce.',
        price: 330,
      ),
      MenuItem(
        name: 'Paneer Tikka Masala',
        description: 'Grilled paneer in creamy tomato masala sauce.',
        price: 330,
      ),
      MenuItem(
        name: 'Punjabi Chole Masala',
        description: 'Spiced chickpeas in tangy tomato gravy, Punjabi style.',
        price: 260,
      ),
      MenuItem(
        name: 'Punjabi Kofta Curry',
        description: 'Spiced meatballs in rich tomato-based curry sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Shahi Paneer',
        description: 'Creamy Indian cottage cheese in rich, aromatic tomato-based gravy.',
        price: 330,
      ),
      MenuItem(
        name: 'Shahi Soya Chap',
        description: 'Rich and creamy vegetarian dish with soya chunks.',
        price: 330,
      ),
      MenuItem(
        name: 'Soya Chap Masala',
        description: 'Savory soya chunks in spicy Indian masala gravy.',
        price: 320,
      ),
      MenuItem(
        name: 'Veg Babri',
        description: 'Vegetarian biryani with mixed vegetables and aromatic spices.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg Patiala',
        description: 'Vegetarian curry with mixed vegetables in aromatic spices.',
        price: 290,
      ),
    ],
  ),
  MenuCategory(
    name: 'Main Course (Non-Veg)',
    items: [
      MenuItem(
        name: 'Butter Chicken',
        description: 'Creamy tomato-based chicken curry with rich buttery flavor.',
        price: 340,
      ),
      MenuItem(
        name: 'Chicken Hyderabadi',
        description: 'Spicy Hyderabadi chicken curry with aromatic flavors.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken Kassa',
        description: 'Spicy Indian chicken curry with aromatic spices.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken Latpat',
        description: 'Spicy chicken stir-fry with aromatic Indian spices.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken Sultana',
        description: 'Tender chicken with sweet and savory sultanas.',
        price: 400,
      ),
      MenuItem(
        name: 'Chicken Tikka Masala',
        description: 'Spiced chicken in creamy tomato sauce; Indian classic.',
        price: 400,
      ),
      MenuItem(
        name: 'Fish Butter Masala',
        description: 'Creamy fish curry with buttery tomato sauce.',
        price: 320,
      ),
      MenuItem(
        name: 'Fish Curry',
        description: 'Spicy curry with tender fish chunks in flavorful sauce.',
        price: 320,
      ),
      MenuItem(
        name: 'Gosht Roghan Josh',
        description: 'Spicy Kashmiri lamb curry with aromatic spices.',
        price: 470,
      ),
      MenuItem(
        name: 'Kadai Murgh',
        description: 'Spicy Indian chicken curry cooked with bell peppers and onions.',
        price: 350,
      ),
      MenuItem(
        name: 'Kadai Mutton',
        description: 'Spicy Indian mutton curry with bell peppers and spices.',
        price: 500,
      ),
      MenuItem(
        name: 'Khashi Mansa Jhola',
        description: 'Nepalese goat stew with bone marrow.',
        price: 470,
      ),
      MenuItem(
        name: 'Kukuda Mansa Jhola',
        description: 'Spicy Nepalese chicken curry with potatoes and bamboo shoots.',
        price: 370,
      ),
      MenuItem(
        name: 'Murgh Rara Masala',
        description: 'Spicy chicken curry with minced meat, aromatic spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Mutton Kassa',
        description: 'Spicy mutton curry with aromatic Indian spices.',
        price: 500,
      ),
      MenuItem(
        name: 'Prawn Malai Curry',
        description: 'Creamy coconut prawn curry with subtle spices.',
        price: 490,
      ),
      MenuItem(
        name: 'Prawn Masala',
        description: 'Spicy prawns cooked in aromatic Indian masala.',
        price: 480,
      ),
      MenuItem(
        name: 'Tawa Chicken Seekh Masala',
        description: 'Spicy grilled chicken skewers with Indian spices.',
        price: 400,
      ),
    ],
  ),
  MenuCategory(
    name: 'Salad & Raita',
    items: [
      MenuItem(
        name: 'Boondi Raita',
        description: 'Yogurt with fried chickpea flour balls.',
        price: 150,
      ),
      MenuItem(
        name: 'Curd',
        description: 'Creamy dairy product, tangy and versatile.',
        price: 100,
      ),
      MenuItem(
        name: 'Fruit Raita',
        description: 'Creamy yogurt with fresh fruits and spices.',
        price: 160,
      ),
      MenuItem(
        name: 'Green Salad',
        description: 'Fresh mix of greens, veggies, and dressing.',
        price: 150,
      ),
      MenuItem(
        name: 'Masala Papad',
        description: 'Crispy papad topped with spicy masala mix.',
        price: 100,
      ),
      MenuItem(
        name: 'Mixed Raita',
        description: 'Creamy yogurt with assorted fruits, nuts, and spices.',
        price: 130,
      ),
      MenuItem(
        name: 'Onion Salad',
        description: 'Crunchy mix of sliced onions with tangy dressing.',
        price: 100,
      ),
      MenuItem(
        name: 'Pineapple Raita',
        description: 'Creamy yogurt with pineapple chunks and aromatic spices.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dal',
    items: [
      MenuItem(
        name: 'Black Dal Makhni',
        description: 'Creamy, rich black lentils cooked with butter and spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Dhaba Dal',
        description: 'Spiced lentils with tomatoes and warming Indian spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Yellow Dal Fry',
        description: 'Lentils cooked in aromatic spices; vegetarian comfort food.',
        price: 230,
      ),
      MenuItem(
        name: 'Yellow Dal Tadka',
        description: 'Spiced lentils with tempered mustard seeds and cumin.',
        price: 230,
      ),
    ],
  ),
  MenuCategory(
    name: 'Bread',
    items: [
      MenuItem(
        name: 'Butter Naan',
        description: 'Soft, fluffy Indian bread brushed with butter.',
        price: 55,
      ),
      MenuItem(
        name: 'Butter Roti',
        description: 'Soft, flaky Indian flatbread brushed with butter.',
        price: 45,
      ),
      MenuItem(
        name: 'Cheese Naan',
        description: 'Cheese-filled flatbread with melted gooey goodness.',
        price: 90,
      ),
      MenuItem(
        name: 'Chicken Keema Paratha',
        description: 'Savory stuffed flatbread with spiced minced chicken filling.',
        price: 160,
      ),
      MenuItem(
        name: 'Garlic Naan',
        description: 'Soft, fluffy Indian bread with aromatic garlic flavor.',
        price: 90,
      ),
      MenuItem(
        name: 'Lachha Paratha',
        description: 'Layered Indian flatbread.',
        price: 70,
      ),
      MenuItem(
        name: 'Masala Kulcha',
        description: 'Stuffed Indian bread with spicy masala filling.',
        price: 80,
      ),
      MenuItem(
        name: 'Missi Roti',
        description: 'Spiced Indian flatbread with gram flour.',
        price: 50,
      ),
      MenuItem(
        name: 'Plain Naan',
        description: 'Soft, fluffy Indian bread.',
        price: 50,
      ),
      MenuItem(
        name: 'Pudina Paratha',
        description: 'Mint-flavored Indian flatbread.',
        price: 70,
      ),
      MenuItem(
        name: 'Tandoori Roti',
        description: 'Traditional Indian unleavened bread cooked in a tandoor oven.',
        price: 40,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rice & Biryani',
    items: [
      MenuItem(
        name: 'Chicken Hyderabadi Biryani',
        description: 'Spiced chicken and rice dish with aromatic flavors.',
        price: 320,
      ),
      MenuItem(
        name: 'Egg Biryani',
        description: 'Fragrant rice dish with seasoned hard-boiled eggs.',
        price: 270,
      ),
      MenuItem(
        name: 'Jeera Pulao',
        description: 'Fragrant cumin rice dish with Indian spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Matar Pulao',
        description: 'Rice pilaf with peas, aromatic spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Mutton Biryani',
        description: 'Spiced rice with tender mutton pieces.',
        price: 420,
      ),
      MenuItem(
        name: 'Steamed Rice',
        description: 'Basic side dish of fluffy rice grains.',
        price: 150,
      ),
      MenuItem(
        name: 'Veg Pulao',
        description: 'Flavorful rice dish with mixed vegetables and aromatic spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Vegetable Biryani',
        description: 'Spiced rice with mixed vegetables and aromatic herbs.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dessert',
    items: [
      MenuItem(
        name: 'Butter Scotch Pastry',
        description: 'Flaky pastry filled with rich butterscotch cream.',
        price: 100,
      ),
      MenuItem(
        name: 'Caramel Custard',
        description: 'Creamy baked dessert with caramel sauce.',
        price: 160,
      ),
      MenuItem(
        name: 'Chocolate Pastry',
        description: 'Decadent chocolate-filled pastry with flaky crust.',
        price: 100,
      ),
      MenuItem(
        name: 'Gulab Jamun',
        description: 'Sweet fried dough balls in sugar syrup.',
        price: 100,
      ),
      MenuItem(
        name: 'Pineapple Pastry',
        description: 'Flaky pastry filled with sweet pineapple filling.',
        price: 100,
      ),
      MenuItem(
        name: 'Rasmalai Pastry',
        description: 'Creamy milk-based dessert with soft cheese dumplings.',
        price: 140,
      ),
      MenuItem(
        name: 'Tutti Frutty',
        description: 'A colorful fruit salad with a variety of fruits.',
        price: 170,
      ),
    ],
  ),
];

const List<MenuCategory> abisKitchenMenu = [
  MenuCategory(
    name: 'Noodles',
    items: [
      MenuItem(
        name: 'Chicken Noodles',
        description: 'Savory chicken and noodles in flavorful broth. May contain egg.',
        price: 140,
      ),
      MenuItem(
        name: 'Chicken Schezwan Noodles',
        description: 'Spicy stir-fried noodles with chicken and Schezwan sauce.',
        price: 160,
      ),
      MenuItem(
        name: 'Egg Noodles',
        description: 'Stir-fried noodles with vegetables and sauces. Contains egg.',
        price: 120,
      ),
      MenuItem(
        name: 'Egg Schezwan Noodles',
        description: 'Spicy Chinese-style noodles with egg. Contains egg.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg Noodles',
        description: 'Stir-fried noodles with mixed vegetables and savory spices.',
        price: 100,
      ),
      MenuItem(
        name: 'Veg Schezwan Noodles',
        description: 'Spicy Chinese-inspired stir-fried noodles with assorted vegetables.',
        price: 120,
      ),
    ],
  ),
  MenuCategory(
    name: 'Soup',
    items: [
      MenuItem(
        name: 'Chicken Hot n Sour Soup',
        description: 'Spicy, tangy soup with chicken, vegetables, and broth. May contain egg.',
        price: 80,
      ),
      MenuItem(
        name: 'Chicken Munchow Soup',
        description: 'Spicy chicken soup with vegetables, noodles. Contains egg.',
        price: 90,
      ),
      MenuItem(
        name: 'Veg Hot n Sour Soup',
        description: 'Spicy and tangy vegetable soup, Chinese style.',
        price: 70,
      ),
      MenuItem(
        name: 'Veg Munchow Soup',
        description: 'Hot Chinese soup with vegetables and crispy noodles.',
        price: 80,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rice',
    items: [
      MenuItem(
        name: 'Biryani Rice',
        description: 'Spiced, aromatic Indian rice dish, often contains meat or eggs.',
        price: 90,
      ),
      MenuItem(
        name: 'Chicken Fried Rice',
        description: 'Savory stir-fried rice with chicken, vegetables. Contains egg.',
        price: 140,
      ),
      MenuItem(
        name: 'Chicken Schezwan Fried Rice',
        description: 'Spicy Schezwan chicken fried rice. Contains egg.',
        price: 160,
      ),
      MenuItem(
        name: 'Curd Rice',
        description: 'South Indian dish of rice mixed with yogurt. Vegetarian.',
        price: 100,
      ),
      MenuItem(
        name: 'Egg Fried Rice',
        description: 'Stir-fried rice with scrambled eggs and veggies. Contains egg.',
        price: 120,
      ),
      MenuItem(
        name: 'Egg Schezwan Fried Rice',
        description: 'Spicy Chinese-style fried rice with egg. Contains egg.',
        price: 140,
      ),
      MenuItem(
        name: 'Jeera Rice',
        description: 'Flavorful Indian basmati rice dish cooked with cumin seeds.',
        price: 80,
      ),
      MenuItem(
        name: 'Paneer Pulao',
        description: 'Flavorful Indian rice dish cooked with paneer and spices.',
        price: 140,
      ),
      MenuItem(
        name: 'Peas Pulao',
        description: 'Indian rice dish cooked with peas and spices. Vegetarian.',
        price: 120,
      ),
      MenuItem(
        name: 'Steam Rice',
        description: 'Fluffy, steamed grains of rice, staple side dish.',
        price: 70,
      ),
      MenuItem(
        name: 'Veg Fried Rice',
        description: 'Stir-fried rice with assorted vegetables and Asian spices.',
        price: 100,
      ),
      MenuItem(
        name: 'Veg Schezwan Fried Rice',
        description: 'Spicy, stir-fried rice with mixed vegetables and Schezwan sauce.',
        price: 120,
      ),
    ],
  ),
  MenuCategory(
    name: 'Bread',
    items: [
      MenuItem(
        name: 'Butter Naan',
        description: 'Soft, fluffy Indian bread, baked in tandoor. Vegetarian friendly.',
        price: 45,
      ),
      MenuItem(
        name: 'Butter Tawa Roti',
        description: 'Buttered Indian flatbread cooked on a tawa, vegetarian-friendly.',
        price: 15,
      ),
      MenuItem(
        name: 'Garlic Naan',
        description: 'Indian flatbread flavored with garlic, butter, and herbs.',
        price: 55,
      ),
      MenuItem(
        name: 'Garlic Paratha',
        description: 'Indian flatbread flavored with garlic, butter, and herbs. Vegetarian.',
        price: 40,
      ),
      MenuItem(
        name: 'Lacha Paratha',
        description: 'Flaky, multi-layered Indian bread, pan-fried. Vegetarian.',
        price: 25,
      ),
      MenuItem(
        name: 'Naan',
        description: 'Soft, fluffy Indian bread, often baked in a tandoor oven.',
        price: 40,
      ),
      MenuItem(
        name: 'Shahi Paratha',
        description: 'Flaky Indian flatbread, often stuffed, fried. May contain egg.',
        price: 45,
      ),
      MenuItem(
        name: 'Tawa Roti',
        description: 'Indian flatbread cooked on a griddle, vegetarian friendly.',
        price: 10,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoor',
    items: [
      MenuItem(
        name: 'Abi\'s Butter Chicken',
        description: 'Creamy, spiced chicken in rich tomato butter sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Angara Kabab',
        description: 'Spicy, grilled meat skewers with Indian spices. Contains egg.',
        price: 270,
      ),
      MenuItem(
        name: 'Barra Kabab',
        description: 'Spiced, skewered, grilled meat kabab. May contain egg.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Kalimirch Tikka',
        description: 'Spicy, peppery Indian grilled chicken tikka. Contains no egg.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Tikka',
        description: 'Spicy, marinated, grilled chicken chunks. Indian origin.',
        price: 180,
      ),
      MenuItem(
        name: 'Tandoori Chicken',
        description: 'Spicy, marinated, grilled Indian chicken dish. Does not contain egg.',
        price: 200,
      ),
    ],
  ),
  MenuCategory(
    name: 'Biryani',
    items: [
      MenuItem(
        name: 'Chicken Handi Biryani',
        description: 'Fragrant chicken and rice cooked in handi-style pot.',
        price: 180,
      ),
      MenuItem(
        name: 'Chicken Tikka Biryani',
        description: 'Spiced chicken and rice dish with aromatic flavors.',
        price: 250,
      ),
      MenuItem(
        name: 'Egg Handi Biryani',
        description: 'Savory biryani with tender eggs in flavorful tomato gravy.',
        price: 130,
      ),
      MenuItem(
        name: 'Mushroom Shahi Handi Biryani',
        description: 'Creamy, spiced, mushroom-based biryani in a traditional handi.',
        price: 180,
      ),
      MenuItem(
        name: 'Mutton Handi Biryani',
        description: 'Spiced mutton and rice cooked in handi pot.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Shahi Handi Biryani',
        description: 'Spiced rice dish with royal cottage cheese, Indian spices. Vegetarian.',
        price: 180,
      ),
      MenuItem(
        name: 'Paneer Tikka Biryani',
        description: 'Spiced grilled paneer with aromatic basmati rice, Indian spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Tandoori Chicken Biryani',
        description: 'Spiced chicken and rice dish with aromatic Indian flavors.',
        price: 250,
      ),
      MenuItem(
        name: 'Veg Shahi Handi Biryani',
        description: 'Flavorful Indian rice dish with mixed vegetables and aromatic spices.',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'Thali',
    items: [
      MenuItem(
        name: 'Chicken Thali',
        description: 'Assorted Indian chicken dishes with rice and bread.',
        price: 180,
      ),
      MenuItem(
        name: 'Paneer Thali',
        description: 'Assorted Indian meal with paneer, rice, and sides.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Thali',
        description: 'Assorted vegetarian dishes on a platter.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Veg Starter',
    items: [
      MenuItem(
        name: 'Babycorn 65',
        description: 'Spicy fried baby corn with Indian flavors.',
        price: 200,
      ),
      MenuItem(
        name: 'Babycorn Chilly',
        description: 'Spicy stir-fried baby corn with peppers and onions.',
        price: 190,
      ),
      MenuItem(
        name: 'Babycorn Salt-n-Pepper',
        description: 'Crispy babycorn with salt and pepper seasoning.',
        price: 200,
      ),
      MenuItem(
        name: 'Gobi 65',
        description: 'Spicy fried cauliflower bites with Indian spices.',
        price: 180,
      ),
      MenuItem(
        name: 'Gobi Manchurian',
        description: 'Crispy cauliflower in tangy sauce, Indo-Chinese fusion.',
        price: 150,
      ),
      MenuItem(
        name: 'Korean Fried Paneer',
        description: 'Crispy paneer with Korean seasoning.',
        price: 250,
      ),
      MenuItem(
        name: 'Mushroom 65',
        description: 'Spicy fried mushrooms with Indian flavors.',
        price: 200,
      ),
      MenuItem(
        name: 'Mushroom Chilly',
        description: 'Spicy stir-fried mushrooms with chili peppers.',
        price: 190,
      ),
      MenuItem(
        name: 'Mushroom Manchurian',
        description: 'Crispy mushroom tossed in tangy Manchurian sauce.',
        price: 190,
      ),
      MenuItem(
        name: 'Mushroom Salt-n-Pepper',
        description: 'Crispy mushrooms seasoned with salt and pepper.',
        price: 200,
      ),
      MenuItem(
        name: 'Paneer 65',
        description: 'Spicy Indian paneer appetizer with bold flavors.',
        price: 200,
      ),
      MenuItem(
        name: 'Paneer Chatpata',
        description: 'Spicy Indian dish with tangy paneer cubes.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Chilly',
        description: 'Spicy Indian stir-fry with paneer cubes and vegetables.',
        price: 190,
      ),
      MenuItem(
        name: 'Paneer Manchurian',
        description: 'Crispy paneer in tangy, spicy Indo-Chinese sauce.',
        price: 190,
      ),
      MenuItem(
        name: 'Paneer Pakoda',
        description: 'Crispy fried Indian cheese fritters.',
        price: 200,
      ),
      MenuItem(
        name: 'Paneer Salt-n-Pepper',
        description: 'Crispy paneer tossed in salt and pepper seasoning.',
        price: 200,
      ),
      MenuItem(
        name: 'Paneer Sauslic',
        description: 'Spicy paneer with sausage-inspired flavors.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Saut-e-Stee',
        description: 'Paneer stir-fry with vegetables and aromatic spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Schezwan Babycorn',
        description: 'Spicy stir-fried baby corn in Schezwan sauce.',
        price: 200,
      ),
      MenuItem(
        name: 'Schezwan Mushroom',
        description: 'Spicy stir-fried mushrooms with Szechuan sauce.',
        price: 200,
      ),
      MenuItem(
        name: 'Schezwan Paneer',
        description: 'Spicy paneer stir-fry with Schezwan sauce.',
        price: 200,
      ),
    ],
  ),
  MenuCategory(
    name: 'Non-Veg Starter',
    items: [
      MenuItem(
        name: 'Chicken 65',
        description: 'Spicy South Indian fried chicken bites with aromatic spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Chettanadu',
        description: 'Spicy South Indian chicken curry with aromatic spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Chilly',
        description: 'Spicy chicken stir-fry with chili peppers and vegetables.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Ghee Fry',
        description: 'Tender chicken cooked in rich ghee, aromatic spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Kathi Kabab',
        description: 'Spiced chicken wrapped in Indian flatbread.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Lollypop',
        description: 'Crispy fried chicken drumettes on a stick.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Manchurian',
        description: 'Spicy Indo-Chinese dish with fried chicken in tangy sauce.',
        price: 190,
      ),
      MenuItem(
        name: 'Chicken Pakoda',
        description: 'Crispy fried chicken bites with Indian spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Roast',
        description: 'Juicy roasted chicken with herbs and spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Salt-n-Pepper',
        description: 'Crispy seasoned chicken with salt and pepper seasoning.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Sauslic',
        description: 'Savory chicken sausage with herbs and spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Saut-e-Stee',
        description: 'Sautéed chicken with vegetables and spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Yang-e-Yang',
        description: 'Spicy Indian chicken dish with aromatic spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Crispy Chicken Chilly',
        description: 'Spicy fried chicken with chili sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Crispy Honey Chilly',
        description: 'Sweet and spicy fried snack with a crunchy coating.',
        price: 230,
      ),
      MenuItem(
        name: 'Crusty Chicken',
        description: 'Crispy fried chicken with a golden crust.',
        price: 230,
      ),
      MenuItem(
        name: 'Dragon Chicken',
        description: 'Spicy Indo-Chinese chicken dish with bold flavors.',
        price: 250,
      ),
      MenuItem(
        name: 'Dragon Wings',
        description: 'Spicy chicken wings with fiery sauce.',
        price: 250,
      ),
      MenuItem(
        name: 'Egg Chilly',
        description: 'Spicy stir-fried eggs with peppers and onions.',
        price: 150,
      ),
      MenuItem(
        name: 'Garlic Chicken',
        description: 'Savory chicken cooked with aromatic garlic.',
        price: 200,
      ),
      MenuItem(
        name: 'Korean Fried Chicken',
        description: 'Crispy double-fried chicken with spicy or sweet sauce.',
        price: 250,
      ),
      MenuItem(
        name: 'Lemon Chicken',
        description: 'Tangy citrus chicken with a hint of lemon zest.',
        price: 200,
      ),
      MenuItem(
        name: 'Pepper Mint Chicken',
        description: 'Spicy chicken stir-fry with fresh mint flavor.',
        price: 250,
      ),
      MenuItem(
        name: 'Schezwan Chicken',
        description: 'Spicy stir-fried chicken in Szechuan sauce.',
        price: 200,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dal',
    items: [
      MenuItem(
        name: 'Dal Fry',
        description: 'Lentils cooked with spices - vegetarian comfort food.',
        price: 80,
      ),
      MenuItem(
        name: 'Dal Mughlai',
        description: 'Creamy lentil stew with aromatic spices.',
        price: 150,
      ),
      MenuItem(
        name: 'Yellow Dal Egg Tadka',
        description: 'Yellow lentil stew with spicy tempered scrambled eggs.',
        price: 120,
      ),
      MenuItem(
        name: 'Yellow Dal Tadka',
        description: 'Creamy lentil soup with aromatic tempered spices.',
        price: 100,
      ),
    ],
  ),
  MenuCategory(
    name: 'Veg',
    items: [
      MenuItem(
        name: 'Mix Veg',
        description: 'Assorted vegetables sautéed in flavorful spices.',
        price: 150,
      ),
      MenuItem(
        name: 'Veg Hyderabadi',
        description: 'Vegetarian Hyderabadi biryani with aromatic spices and vegetables.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Kadhai',
        description: 'Spicy mixed vegetable stir-fry with aromatic Indian spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Kolhapuri',
        description: 'Spicy mixed vegetable curry with Kolhapuri masala.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Kundan Masala',
        description: 'Vegetarian mixed vegetable curry with aromatic Indian spices.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Sabnam',
        description: 'Mixed vegetable curry with aromatic spices and herbs.',
        price: 220,
      ),
      MenuItem(
        name: 'Veh Begum Bahar',
        description: 'Vegetarian dish with mixed vegetables and aromatic spices.',
        price: 230,
      ),
    ],
  ),
  MenuCategory(
    name: 'Paneer',
    items: [
      MenuItem(
        name: 'Matar Paneer',
        description: 'Creamy Indian dish with peas and paneer cheese.',
        price: 200,
      ),
      MenuItem(
        name: 'Paneer Bharta',
        description: 'Spicy mashed paneer cooked with aromatic spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Paneer Butter Masala',
        description: 'Creamy Indian cottage cheese in rich tomato butter sauce.',
        price: 190,
      ),
      MenuItem(
        name: 'Paneer Dopayaza',
        description: 'Paneer in onion-rich gravy.',
        price: 210,
      ),
      MenuItem(
        name: 'Paneer Hyderabadi',
        description: 'Spicy paneer curry with Hyderabadi flavors.',
        price: 200,
      ),
      MenuItem(
        name: 'Paneer Kadhai',
        description: 'Paneer cooked with bell peppers and Indian spices.',
        price: 210,
      ),
      MenuItem(
        name: 'Paneer Kashmiri Handi',
        description: 'Rich tomato-based curry with paneer and aromatic spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Lahori',
        description: 'Spicy paneer curry with traditional Lahori flavors.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Manpasand',
        description: 'Creamy paneer curry with aromatic spices.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Punjabi',
        description: 'Paneer cubes cooked in traditional Punjabi spices and gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Tikka Lababdar',
        description: 'Spiced cottage cheese in creamy tomato gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Shahi Paneer',
        description: 'Creamy Indian curry with paneer in rich tomato gravy.',
        price: 240,
      ),
    ],
  ),
  MenuCategory(
    name: 'Mushroom',
    items: [
      MenuItem(
        name: 'Afgani Mushroom',
        description: 'Spicy sautéed mushrooms with Afghan flavors.',
        price: 240,
      ),
      MenuItem(
        name: 'Kadhai Mushroom',
        description: 'Spicy sautéed mushrooms with bell peppers and Indian spices.',
        price: 210,
      ),
      MenuItem(
        name: 'Mushroom Dopyaza',
        description: 'Sautéed mushrooms with onions and spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Mushroom Handi',
        description: 'Creamy mushroom curry cooked in a traditional Indian handi pot.',
        price: 250,
      ),
      MenuItem(
        name: 'Mushroom Hyderabadi',
        description: 'Savory mushroom curry with Hyderabadi spices and flavors.',
        price: 200,
      ),
      MenuItem(
        name: 'Mushroom Masala',
        description: 'Savory vegetarian dish with spiced mushroom and rich gravy.',
        price: 190,
      ),
      MenuItem(
        name: 'Mushroom Muntaz',
        description: 'Creamy mushroom dish with a touch of muntaz spice.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chicken',
    items: [
      MenuItem(
        name: 'Chicken Albela',
        description: 'Succulent chicken marinated in aromatic spices and grilled.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Amritsari',
        description: 'Crispy Indian chicken marinated in spicy yogurt and fried.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Butter Masala',
        description: 'Creamy tomato-based chicken curry with aromatic spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Curry',
        description: 'Spicy and flavorful Indian chicken stew with aromatic spices.',
        price: 160,
      ),
      MenuItem(
        name: 'Chicken Dopyaza',
        description: 'Chicken and onions cooked in flavorful Indian spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Hyderabadi',
        description: 'Spicy and flavorful Indian chicken dish with aromatic spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Irani',
        description: 'Tender grilled chicken with aromatic Iranian spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Kassa',
        description: 'Spicy Indian chicken curry with aromatic flavors.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Keema',
        description: 'Spiced ground chicken with aromatic spices and herbs.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Korma',
        description: 'Creamy and mild Indian chicken curry with aromatic spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Chicken Lalpari',
        description: 'Spicy chicken curry with aromatic Indian spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Latpat',
        description: 'Spicy chicken stir-fry with aromatic Indian spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Chicken Nizami Handi',
        description: 'Creamy chicken curry with aromatic spices.',
        price: 340,
      ),
      MenuItem(
        name: 'Chicken Rana Masala',
        description: 'Spicy chicken curry with aromatic Indian spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Kadhai Chicken',
        description: 'Spicy Indian chicken stir-fry with bell peppers and tomatoes.',
        price: 210,
      ),
      MenuItem(
        name: 'Murgh Rara Masala',
        description: 'Spicy chicken curry with minced meat.',
        price: 250,
      ),
      MenuItem(
        name: 'Patiala Chicken',
        description: 'Spicy Punjabi chicken with rich tomato gravy.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Mutton',
    items: [
      MenuItem(
        name: 'Bhuna Gosht',
        description: 'Spicy, slow-cooked Indian lamb curry.',
        price: 340,
      ),
      MenuItem(
        name: 'Mutton Curry',
        description: 'Spiced mutton in flavorful curry sauce.',
        price: 180,
      ),
      MenuItem(
        name: 'Mutton Dewani Handi',
        description: 'Mutton cooked in a rich Indian gravy.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Masala',
        description: 'Spiced mutton curry with aromatic Indian flavors.',
        price: 190,
      ),
      MenuItem(
        name: 'Mutton Rogan Josh',
        description: 'Spiced mutton curry with rich tomato gravy.',
        price: 200,
      ),
      MenuItem(
        name: 'Nawabi Gosht',
        description: 'Rich Mughlai lamb curry with aromatic spices.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoori Gravy',
    items: [
      MenuItem(
        name: 'Chicken Tikka Masala',
        description: 'Creamy tomato-based curry with tender chicken pieces.',
        price: 250,
      ),
      MenuItem(
        name: 'Murgh Punjabi',
        description: 'Spicy Punjabi chicken curry with bold flavors.',
        price: 320,
      ),
      MenuItem(
        name: 'Paneer Tikka Masala',
        description: 'Grilled paneer in creamy tomato curry with Indian spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Tandoori Chicken Butter Masala',
        description: 'Tandoori chicken in creamy buttery tomato sauce.',
        price: 300,
      ),
    ],
  ),
  MenuCategory(
    name: 'Egg',
    items: [
      MenuItem(
        name: 'Egg Bhurji',
        description: 'Spiced scrambled eggs with onions, tomatoes, and Indian spices.',
        price: 70,
      ),
      MenuItem(
        name: 'Egg Bhurji Curry',
        description: 'Spicy scrambled eggs in flavorful curry sauce.',
        price: 100,
      ),
      MenuItem(
        name: 'Egg Curry',
        description: 'Savory and aromatic curry with tender boiled eggs.',
        price: 90,
      ),
      MenuItem(
        name: 'Egg Masala',
        description: 'Spicy Indian curry with hard-boiled eggs.',
        price: 100,
      ),
      MenuItem(
        name: 'Omlet',
        description: 'Fluffy egg dish with fillings, cooked to perfection.',
        price: 60,
      ),
    ],
  ),
  MenuCategory(
    name: 'Salad & Raita',
    items: [
      MenuItem(
        name: 'Green Salad',
        description: 'Fresh mix of lettuce, cucumber, and avocado with vinaigrette dressing.',
        price: 50,
      ),
      MenuItem(
        name: 'Mix Raita',
        description: 'Creamy yogurt with diced vegetables and aromatic spices.',
        price: 50,
      ),
      MenuItem(
        name: 'Onion Salad',
        description: 'Refreshing salad with thinly sliced onions and zesty dressing.',
        price: 30,
      ),
      MenuItem(
        name: 'Plain Curd',
        description: 'Creamy, tangy yogurt perfect for pairing with spicy dishes.',
        price: 30,
      ),
    ],
  ),
];

const List<MenuCategory> gokulPureVegMenu = [
  MenuCategory(
    name: 'South Indian',
    items: [
      MenuItem(
        name: 'Cheese Onion Masala Dosa',
        description: 'A savory dosa with cheese and onion filling.',
        price: 140,
      ),
      MenuItem(
        name: 'Gokul Spl. Dosa',
        description: 'Savory South Indian crepe, a delicious specialty.',
        price: 170,
      ),
      MenuItem(
        name: 'Idly 2pc',
        description: 'Steamed rice cakes, a popular South Indian breakfast.',
        price: 75,
      ),
      MenuItem(
        name: 'Masala Dosa',
        description: 'Savory, crispy crepe with spiced potato filling, a South Indian delight.',
        price: 130,
      ),
      MenuItem(
        name: 'Masala Upma',
        description: 'Savory South Indian semolina dish, a flavorful and aromatic breakfast option.',
        price: 75,
      ),
      MenuItem(
        name: 'Mysore Masala Dosa',
        description: 'Savory South Indian crepe with a spiced potato filling.',
        price: 150,
      ),
      MenuItem(
        name: 'Onion Masala Dosa',
        description: 'Savory South Indian crepe with spiced potato and onion filling.',
        price: 140,
      ),
      MenuItem(
        name: 'Rava Masala Dosa',
        description: 'Crispy, savory dosa with a flavorful potato filling.',
        price: 140,
      ),
      MenuItem(
        name: 'Rava Plain Dosa',
        description: 'Crispy, savory South Indian crepe, a delicious breakfast or light meal.',
        price: 120,
      ),
      MenuItem(
        name: 'Spl. Uttpam',
        description: 'Savory South Indian pancake with toppings.',
        price: 130,
      ),
      MenuItem(
        name: 'Vada 2pc',
        description: 'Crispy fried lentil donuts, savory South Indian snack.',
        price: 75,
      ),
    ],
  ),
  MenuCategory(
    name: 'Soup',
    items: [
      MenuItem(
        name: '8-Treasure Soup',
        description: 'A rich, savory soup with eight precious ingredients.',
        price: 150,
      ),
      MenuItem(
        name: 'Clear Soup',
        description: 'Light, savory broth, perfect for a gentle, warm start.',
        price: 150,
      ),
      MenuItem(
        name: 'Ema Datshi Soup',
        description: 'A spicy, cheesy Bhutanese chili and cheese soup.',
        price: 170,
      ),
      MenuItem(
        name: 'Hot & Sour Soup',
        description: 'Spicy, tangy, and savory soup with vegetables and tofu.',
        price: 150,
      ),
      MenuItem(
        name: 'Indonesian Soup',
        description: 'Aromatic, savory, and flavorful Indonesian soup with rich spices.',
        price: 170,
      ),
      MenuItem(
        name: 'Lemon Coriander Soup',
        description: 'Refreshing, tangy, and aromatic soup with lemon and coriander flavors.',
        price: 150,
      ),
      MenuItem(
        name: 'Taco Soup',
        description: 'Hearty, flavorful soup with a Tex-Mex twist.',
        price: 160,
      ),
      MenuItem(
        name: 'Tomato Dhania Sorbo',
        description: 'A tangy tomato and coriander soup.',
        price: 150,
      ),
      MenuItem(
        name: 'Veg Manchow Soup',
        description: 'Spicy, savory, and tangy vegetable soup with crispy noodles.',
        price: 150,
      ),
      MenuItem(
        name: 'Veg Sweet Corn Soup',
        description: 'Hearty vegetarian soup with sweet corn.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Poori Sabji',
    items: [
      MenuItem(
        name: 'Aloo Paratha With Curd (2pc)',
        description: 'Savory potato-stuffed flatbread served with refreshing curd.',
        price: 140,
      ),
      MenuItem(
        name: 'Chole Bhature 2pc',
        description: 'Flavorful fried bread with spiced chickpea curry.',
        price: 140,
      ),
      MenuItem(
        name: 'Plain Paratha With Aloo Matar Ki Sabji',
        description: 'Flatbread with potato and pea curry.',
        price: 120,
      ),
      MenuItem(
        name: 'Poori With Subji',
        description: 'Fluffy fried bread served with a flavorful vegetable curry.',
        price: 110,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter',
    items: [
      MenuItem(
        name: '3 Treasure Veg in Chilly Garlic Sauce',
        description: 'Assorted vegetables in a spicy garlic sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'American Chopsuey',
        description: 'Sweet and sour noodles with vegetables and meat.',
        price: 350,
      ),
      MenuItem(
        name: 'American Corn Salt & Pepper',
        description: 'Savory American corn seasoned with salt and pepper.',
        price: 300,
      ),
      MenuItem(
        name: 'Assorted Vegetable in Lemon Pepper Sauce',
        description: 'Assorted vegetables in a tangy lemon pepper sauce.',
        price: 290,
      ),
      MenuItem(
        name: 'Cantonise Veg',
        description: 'A vibrant blend of fresh vegetables, Cantonese style.',
        price: 290,
      ),
      MenuItem(
        name: 'Cauliflower in Schezwan Sauce',
        description: 'Spicy cauliflower in Schezwan sauce, a flavorful starter.',
        price: 280,
      ),
      MenuItem(
        name: 'Ch\'ing Pong Cottage Cheese',
        description: 'A starter featuring cottage cheese.',
        price: 310,
      ),
      MenuItem(
        name: 'Cheese Cron Patties',
        description: 'Savory cheese patties, crispy and rich.',
        price: 310,
      ),
      MenuItem(
        name: 'Chilly Paneer',
        description: 'Spicy Indian cottage cheese appetizer, popular vegetarian dish.',
        price: 315,
      ),
      MenuItem(
        name: 'Chinese Platter',
        description: 'Assorted Chinese appetizers, perfect for sharing.',
        price: 490,
      ),
      MenuItem(
        name: 'Cilantro Paneer',
        description: 'Savory Indian cheese dish with fresh cilantro.',
        price: 320,
      ),
      MenuItem(
        name: 'Cottage Cheese Babycorn Lolypop',
        description: 'Crispy cottage cheese and babycorn lollipop.',
        price: 300,
      ),
      MenuItem(
        name: 'Crispy Broccoli Cheesy Garlic',
        description: 'Crispy broccoli with cheesy garlic.',
        price: 380,
      ),
      MenuItem(
        name: 'Crispy Chilly Babycorn',
        description: 'Crispy, spicy, and flavorful babycorn appetizer.',
        price: 290,
      ),
      MenuItem(
        name: 'Crispy Honey Chilly Potato',
        description: 'Crispy, sweet, and spicy potato appetizer.',
        price: 270,
      ),
      MenuItem(
        name: 'Crispy Mushroom Cheesy Garlic',
        description: 'Crispy, cheesy, garlicky mushrooms, a delightful starter.',
        price: 350,
      ),
      MenuItem(
        name: 'Crispy Paneer Finger',
        description: 'Crispy paneer, seasoned and fried, perfect as a starter.',
        price: 220,
      ),
      MenuItem(
        name: 'Crispy Vegetable',
        description: 'Golden fried vegetables, crispy and flavorful, perfect as a starter.',
        price: 280,
      ),
      MenuItem(
        name: 'Devil Potato',
        description: 'Spicy potato dish, often crispy and flavorful.',
        price: 280,
      ),
      MenuItem(
        name: 'Dragon Roll',
        description: 'Savory sushi roll with eel, avocado, and cucumber.',
        price: 270,
      ),
      MenuItem(
        name: 'Five Spice Cottage Cheese',
        description: 'Flavorful cottage cheese with a blend of aromatic five spices.',
        price: 320,
      ),
      MenuItem(
        name: 'Honey Chilli Paneer',
        description: 'Spicy, sweet, crispy paneer appetizer.',
        price: 315,
      ),
      MenuItem(
        name: 'Lovely Corn',
        description: 'Delicious and sweet corn, a delightful starter.',
        price: 290,
      ),
      MenuItem(
        name: 'Mushroom Chilly',
        description: 'Spicy, flavorful mushroom dish, perfect as a starter.',
        price: 315,
      ),
      MenuItem(
        name: 'Mushroom Salt & Pepper',
        description: 'Savory, crispy mushrooms with a delightful salt and pepper seasoning.',
        price: 315,
      ),
      MenuItem(
        name: 'Mushroom, Green Peas, Cauliflower',
        description: 'Assortment of mushrooms, green peas, and cauliflower.',
        price: 290,
      ),
      MenuItem(
        name: 'Oriented Veg',
        description: 'Flavorful vegetables, artfully prepared.',
        price: 300,
      ),
      MenuItem(
        name: 'Paneer Ball in Hot Garlic Sauce',
        description: 'Flavorful paneer balls in a spicy garlic sauce.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Cheesy Garlic Sauce',
        description: 'Cheesy garlic paneer in sauce, a delicious and flavorful starter.',
        price: 350,
      ),
      MenuItem(
        name: 'Paneer Parsley',
        description: 'Delicious paneer with fresh parsley, a delightful vegetarian starter.',
        price: 310,
      ),
      MenuItem(
        name: 'Paneer Shanghai',
        description: 'Spicy, crispy paneer with a tangy, sweet, and savory Shanghai sauce.',
        price: 315,
      ),
      MenuItem(
        name: 'Shanghai Roll',
        description: 'Savory fried spring roll with seasoned meat and vegetables.',
        price: 310,
      ),
      MenuItem(
        name: 'Stir Fried Veg Saute',
        description: 'Delicious stir-fried vegetables, lightly seasoned and sautéed to perfection.',
        price: 280,
      ),
      MenuItem(
        name: 'Stuffed Peppery Mushroom',
        description: 'Flavorful mushrooms, stuffed with a peppery, savory filling.',
        price: 300,
      ),
      MenuItem(
        name: 'Tandoori Paneer Chilli',
        description: 'Spicy tandoori paneer with a chili kick.',
        price: 350,
      ),
      MenuItem(
        name: 'Veg Dumka',
        description: 'Delicious vegetarian dish, rich in flavor and spices.',
        price: 295,
      ),
      MenuItem(
        name: 'Veg Dumpling in Green Pepper Sauce',
        description: 'Delicious steamed dumplings in a flavorful green pepper sauce.',
        price: 295,
      ),
      MenuItem(
        name: 'Veg Manchurian',
        description: 'Savory, deep-fried vegetable balls in a tangy, spicy sauce.',
        price: 285,
      ),
      MenuItem(
        name: 'Veg Mandarin',
        description: 'A vegetarian starter with a mandarin flavor.',
        price: 305,
      ),
      MenuItem(
        name: 'Veg Spring Roll',
        description: 'Crispy fried rolls with a delicious vegetable filling.',
        price: 310,
      ),
      MenuItem(
        name: 'Vegetable in Hot Garlic Sauce',
        description: 'Mixed vegetables in a spicy garlic sauce.',
        price: 280,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rice & Noodles',
    items: [
      MenuItem(
        name: 'Burnt Garlic Fried Rice',
        description: 'Savory fried rice with aromatic burnt garlic flavor.',
        price: 270,
      ),
      MenuItem(
        name: 'Five Jewels Fried Rice',
        description: 'A delightful blend of rice and various ingredients, stir-fried to perfection.',
        price: 270,
      ),
      MenuItem(
        name: 'Flat Rice Noodles',
        description: 'Thin, wide noodles, perfect for stir-fries.',
        price: 290,
      ),
      MenuItem(
        name: 'Gokul Spl Fried Rice',
        description: 'Delicious Gokul Special Fried Rice with a unique flavor.',
        price: 270,
      ),
      MenuItem(
        name: 'Hakka Noodle',
        description: 'Savory stir-fried noodles with vegetables and a hint of spice.',
        price: 240,
      ),
      MenuItem(
        name: 'Mongolian Noodle',
        description: 'Savory noodles with tender meat and vegetables, stir-fried to perfection.',
        price: 280,
      ),
      MenuItem(
        name: 'Mongolian Rice',
        description: 'Savory rice with tender meat and vegetables, stir-fried to perfection.',
        price: 290,
      ),
      MenuItem(
        name: 'Pan Fried Noodle',
        description: 'Savory pan-fried noodles with crisp edges and tender interior.',
        price: 270,
      ),
      MenuItem(
        name: 'Sanghai Noodle',
        description: 'Flavorful Sanghai noodles, a delicious rice and noodle dish.',
        price: 260,
      ),
      MenuItem(
        name: 'Schezwan Noodle Veg',
        description: 'Spicy vegetable noodles, Schezwan style.',
        price: 270,
      ),
      MenuItem(
        name: 'Singapuri Noodle',
        description: 'Savory noodles with vegetables, tofu, and a hint of spice.',
        price: 270,
      ),
      MenuItem(
        name: 'Special Hakka Noodle',
        description: 'Flavorful Hakka noodles, a delicious Indo-Chinese fusion.',
        price: 270,
      ),
      MenuItem(
        name: 'Stir Fired Noodle Veg',
        description: 'Delicious stir-fried noodles with fresh vegetables.',
        price: 270,
      ),
      MenuItem(
        name: 'Tripple Fried Rice',
        description: 'Delicious fried rice, expertly prepared with a flavorful blend of ingredients.',
        price: 300,
      ),
      MenuItem(
        name: 'Veg Fried Rice',
        description: 'Savory stir-fried rice with vegetables.',
        price: 250,
      ),
      MenuItem(
        name: 'Vegetable Chopesy',
        description: 'Stir-fried noodles with crisp vegetables and savory sauce.',
        price: 290,
      ),
    ],
  ),
  MenuCategory(
    name: 'Sandwich',
    items: [
      MenuItem(
        name: 'Basil Special Sandwich',
        description: 'A special sandwich with basil, delicious and fresh.',
        price: 200,
      ),
      MenuItem(
        name: 'Cheese Grilled Sandwich',
        description: 'A warm, gooey, cheesy, grilled bread delight.',
        price: 200,
      ),
      MenuItem(
        name: 'Corn Cheese Grilled Sandwich',
        description: 'Warm, gooey, cheesy corn sandwich.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Grilled Sandwich',
        description: 'Delicious grilled sandwich with fresh vegetables.',
        price: 180,
      ),
    ],
  ),
  MenuCategory(
    name: 'Pasta',
    items: [
      MenuItem(
        name: 'Creamy Pasta With Pink Sauce',
        description: 'Creamy pasta with pink sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Pasta Al Forno',
        description: 'Baked pasta dish with rich sauce and cheese.',
        price: 280,
      ),
      MenuItem(
        name: 'Pasta Alfredo',
        description: 'Creamy pasta with rich, savory Alfredo sauce.',
        price: 240,
      ),
      MenuItem(
        name: 'Pasta Arrabbita',
        description: 'Spicy tomato pasta with garlic and chili.',
        price: 240,
      ),
      MenuItem(
        name: 'Pasta Pomodoro',
        description: 'Classic Italian pasta with fresh tomato sauce, basil, and Parmesan.',
        price: 260,
      ),
      MenuItem(
        name: 'Pasta with Pesto Sauce',
        description: 'Delicious pasta with vibrant pesto sauce.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Spaghetti',
    items: [
      MenuItem(
        name: 'Creamy Garlic Rose Spaghetti',
        description: 'Creamy garlic rose spaghetti.',
        price: 260,
      ),
      MenuItem(
        name: 'Greek Style Spaghetti',
        description: 'Flavorful Greek-style spaghetti with a Mediterranean twist.',
        price: 240,
      ),
      MenuItem(
        name: 'Spaghetti Aglio Olio',
        description: 'Garlic, olive oil, and chili flakes tossed with spaghetti.',
        price: 200,
      ),
      MenuItem(
        name: 'Spaghetti Pomodoro',
        description: 'Classic Italian spaghetti with a fresh tomato sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Spaghetti With Pesto Sauce',
        description: 'Spaghetti with pesto sauce.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Pizza',
    items: [
      MenuItem(
        name: 'Basil Special Pizza',
        description: 'Fresh basil, mozzarella, and savory tomato sauce.',
        price: 280,
      ),
      MenuItem(
        name: 'Hawalian Pizza',
        description: 'Sweet and savory pizza with ham, pineapple, and cheese.',
        price: 240,
      ),
      MenuItem(
        name: 'Indianapolis Pizza',
        description: 'A delicious pizza with unique local flavors.',
        price: 280,
      ),
      MenuItem(
        name: 'Italian Style Pizza',
        description: 'Classic Italian pizza, flavorful and satisfying.',
        price: 240,
      ),
      MenuItem(
        name: 'Margherita Blanket',
        description: 'A warm, cheesy, and delicious pizza pocket.',
        price: 220,
      ),
      MenuItem(
        name: 'Margherita Pizza',
        description: 'Classic Italian pizza with tomato, mozzarella, and basil.',
        price: 180,
      ),
      MenuItem(
        name: 'Mediterraean Pizza',
        description: 'Flavorful pizza with Mediterranean ingredients like feta, olives, and vegetables.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Makhani Pizza',
        description: 'Creamy paneer, rich makhani sauce, and cheesy pizza perfection.',
        price: 240,
      ),
      MenuItem(
        name: 'Pizza Al Pesto',
        description: 'Delicious pesto pizza with fresh ingredients.',
        price: 270,
      ),
    ],
  ),
  MenuCategory(
    name: 'Salads',
    items: [
      MenuItem(
        name: 'Boondi Raita',
        description: 'A yogurt-based side dish with fried gram flour pearls.',
        price: 100,
      ),
      MenuItem(
        name: 'Crispy Noodle Salad',
        description: 'Crunchy noodles with fresh vegetables and dressing.',
        price: 180,
      ),
      MenuItem(
        name: 'Fresh Garden Green Salad',
        description: 'Crisp, fresh greens with a light, refreshing taste.',
        price: 110,
      ),
      MenuItem(
        name: 'Kim Chi Salad',
        description: 'Spicy, fermented cabbage salad, a Korean delicacy.',
        price: 110,
      ),
      MenuItem(
        name: 'Mix Fruit Raita',
        description: 'Creamy yogurt with mixed fruits, a refreshing side dish.',
        price: 120,
      ),
      MenuItem(
        name: 'Pineapple Raita',
        description: 'Sweet and tangy yogurt dish with pineapple.',
        price: 120,
      ),
      MenuItem(
        name: 'Plain Curd',
        description: 'Simple, refreshing curd, a cool and creamy salad accompaniment.',
        price: 100,
      ),
    ],
  ),
];

const List<MenuCategory> daawatMenu = [
  MenuCategory(
    name: 'Soup',
    items: [
      MenuItem(
        name: 'Non Veg. Hot n Sour Soup',
        description: 'Spicy soup with meat, vegetables, and tangy flavors.',
        price: 130,
      ),
      MenuItem(
        name: 'Non Veg. Lemon Coriander Soup',
        description: 'Contains egg. Tangy soup with fresh coriander.',
        price: 130,
      ),
      MenuItem(
        name: 'Non Veg. Manchaw Soup',
        description: 'Spicy Chinese soup with vegetables and meat.',
        price: 130,
      ),
      MenuItem(
        name: 'Non Veg. Sweet Corn Soup',
        description: 'Savory sweet corn soup with chicken pieces.',
        price: 130,
      ),
      MenuItem(
        name: 'Veg Manchaw Soup',
        description: 'Spicy Indo-Chinese vegetable soup with crispy noodles.',
        price: 110,
      ),
      MenuItem(
        name: 'Veg. Hot n Sour Soup',
        description: 'Vegetarian spicy and tangy soup with vegetables.',
        price: 100,
      ),
      MenuItem(
        name: 'Veg. Lemon Coriander Soup',
        description: 'Refreshing and tangy vegetarian soup with lemon and coriander.',
        price: 110,
      ),
      MenuItem(
        name: 'Veg. Sweet Corn Soup',
        description: 'Vegetarian sweet corn soup with fresh corn kernels.',
        price: 110,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoori',
    items: [
      MenuItem(
        name: 'Chicken Akbari Kebab',
        description: 'Tender chicken kebabs with aromatic spices and creamy marinade.',
        price: 330,
      ),
      MenuItem(
        name: 'Chicken Cheese Kebab',
        description: 'Grilled chicken kebabs with melted cheese.',
        price: 330,
      ),
      MenuItem(
        name: 'Chicken Gulmuhar Kebab',
        description: 'Spicy grilled chicken kebabs with Indian herbs and spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Chicken Hariyali Kebab',
        description: 'Marinated green chicken grilled to perfection.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Malai Kebab',
        description: 'Tender chicken marinated in creamy yogurt and spices.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Reshmi Kebab',
        description: 'Tender chicken marinated in creamy, spiced yogurt mixture.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Tikka Kebab',
        description: 'Grilled marinated chicken skewers with Indian spices.',
        price: 290,
      ),
      MenuItem(
        name: 'Tandoori Chicken',
        description: 'Spicy grilled chicken marinated in yogurt and Indian spices.',
        price: 230,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter ( Veg)',
    items: [
      MenuItem(
        name: 'Chilly Paneer',
        description: 'Spicy Indo-Chinese paneer stir-fry with peppers and onions.',
        price: 200,
      ),
      MenuItem(
        name: 'Crispy Baby Corn Chilly',
        description: 'Crispy baby corn with spicy chili sauce.',
        price: 190,
      ),
      MenuItem(
        name: 'Lovely Corn',
        description: 'Delicious corn sautéed with butter and seasonings.',
        price: 180,
      ),
      MenuItem(
        name: 'Mushroom Chilli',
        description: 'Spicy mushroom stir-fry with chili peppers.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer 65',
        description: 'Spicy and crispy Indian paneer appetizer.',
        price: 210,
      ),
      MenuItem(
        name: 'Paneer Pakoda',
        description: 'Crispy paneer fritters with Indian spices.',
        price: 200,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter ( Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken 65',
        description: 'Spicy South Indian fried chicken.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Afghani',
        description: 'Tender chicken marinated in yogurt and spices, grilled to perfection.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Drumstick',
        description: 'Crispy fried chicken drumstick with savory seasoning.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Lollipop',
        description: 'Fried chicken drumettes with a flavorful glaze.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Majestic',
        description: 'Spicy and crispy South Indian chicken appetizer.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Manchurian',
        description: 'Tangy and spicy Indo-Chinese chicken dish.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Pakoda',
        description: 'Crispy fried chicken bites with Indian spices.',
        price: 220,
      ),
      MenuItem(
        name: 'Chilly Chicken Dry',
        description: 'Spicy stir-fried chicken with peppers and onions, no gravy.',
        price: 210,
      ),
      MenuItem(
        name: 'Chilly Chicken Gravy',
        description: 'Spicy chicken in flavorful gravy with vegetables.',
        price: 220,
      ),
      MenuItem(
        name: 'Schezwan Chicken',
        description: 'Spicy stir-fried chicken with Szechuan peppercorns and chili.',
        price: 290,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dum Biryani',
    items: [
      MenuItem(
        name: 'Biryani Rice',
        description: 'Spiced rice dish with meat or vegetables.',
        price: 110,
      ),
      MenuItem(
        name: 'Chicken 65 Biryani',
        description: 'Spicy chicken and rice dish with aromatic Indian spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Biryani',
        description: 'Spiced rice cooked with chicken, aromatic Indian flavors.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Biryani Special',
        description: 'Flavorful rice dish with tender chicken and aromatic spices.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Nawabi Biryani',
        description: 'Flavorful rice dish with spiced chicken, nuts, and raisins.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Tandoori Biryani',
        description: 'Spicy chicken and rice dish with aromatic Indian flavors.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Tikka Biryani',
        description: 'Spiced chicken and rice blend with aromatic flavors.',
        price: 250,
      ),
      MenuItem(
        name: 'Egg Biryani',
        description: 'Savory rice dish with aromatic spices, hard-boiled eggs.',
        price: 140,
      ),
      MenuItem(
        name: 'Mutton Biryani',
        description: 'Spiced rice with tender mutton pieces.',
        price: 210,
      ),
      MenuItem(
        name: 'Special Mutton Biryani',
        description: 'Flavorful mutton and aromatic rice cooked to perfection.',
        price: 270,
      ),
      MenuItem(
        name: 'Special Veg Biryani',
        description: 'Vegetarian biryani with aromatic spices and mixed vegetables.',
        price: 160,
      ),
      MenuItem(
        name: 'Veg Biryani',
        description: 'Vegetarian rice dish with aromatic spices and vegetables.',
        price: 140,
      ),
    ],
  ),
  MenuCategory(
    name: 'Bread',
    items: [
      MenuItem(
        name: 'Aalu Paratha',
        description: 'Stuffed Indian flatbread with spiced potatoes.',
        price: 50,
      ),
      MenuItem(
        name: 'Butter Naan',
        description: 'Soft, fluffy Indian flatbread with a buttery finish.',
        price: 50,
      ),
      MenuItem(
        name: 'Butter Rumali Roti',
        description: 'Thin, soft Indian flatbread with buttery flavor.',
        price: 40,
      ),
      MenuItem(
        name: 'Masala Kulcha',
        description: 'Indian stuffed bread with spicy potato filling.',
        price: 70,
      ),
      MenuItem(
        name: 'Naan',
        description: 'Soft and fluffy Indian bread.',
        price: 45,
      ),
      MenuItem(
        name: 'Rumali Roti',
        description: 'Thin Indian bread, perfect for scooping up curries.',
        price: 35,
      ),
      MenuItem(
        name: 'Tandoori Paratha',
        description: 'Flaky Indian flatbread with tandoori spices, perfect for dipping.',
        price: 50,
      ),
      MenuItem(
        name: 'Tandoori Roti',
        description: 'Indian flatbread baked in a tandoor.',
        price: 25,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rice / Dal',
    items: [
      MenuItem(
        name: 'Black Dal Tadka',
        description: 'Creamy lentils tempered with aromatic spices.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Fried Rice',
        description: 'Savory stir-fried rice with chicken and vegetables.',
        price: 190,
      ),
      MenuItem(
        name: 'Dal Fry',
        description: 'Lentil curry with spices and herbs.',
        price: 90,
      ),
      MenuItem(
        name: 'Dal Maharaja',
        description: 'Creamy lentil stew with aromatic spices and buttery finish.',
        price: 130,
      ),
      MenuItem(
        name: 'Dal Makhni',
        description: 'Creamy lentils cooked with spices and butter.',
        price: 170,
      ),
      MenuItem(
        name: 'Egg Fried Rice',
        description: 'Fried rice with scrambled eggs.',
        price: 170,
      ),
      MenuItem(
        name: 'Egg Tadka Dal',
        description: 'Lentils cooked with scrambled eggs and aromatic spices.',
        price: 140,
      ),
      MenuItem(
        name: 'Jeera Rice',
        description: 'Flavorful cumin-infused Indian rice dish.',
        price: 100,
      ),
      MenuItem(
        name: 'Mix Fried Rice',
        description: 'Flavorful fried rice with a variety of mixed ingredients.',
        price: 220,
      ),
      MenuItem(
        name: 'Non-Veg Schezwan Fried Rice',
        description: 'Spicy fried rice with non-veg ingredients.',
        price: 210,
      ),
      MenuItem(
        name: 'Steam Rice',
        description: 'Fluffy white rice cooked with steam.',
        price: 80,
      ),
      MenuItem(
        name: 'Veg Fried Rice',
        description: 'Delicious vegetable medley stir-fried with rice.',
        price: 150,
      ),
      MenuItem(
        name: 'Veg Schezwan Fried Rice',
        description: 'Spicy vegetable fried rice with Schezwan sauce.',
        price: 160,
      ),
      MenuItem(
        name: 'Yellow Dal Tadka',
        description: 'Lentils cooked with spices and tempered with clarified butter.',
        price: 110,
      ),
    ],
  ),
  MenuCategory(
    name: 'Main Course ( Veg)',
    items: [
      MenuItem(
        name: 'Dum Aloo',
        description: 'Spicy Indian potato curry with aromatic spices.',
        price: 100,
      ),
      MenuItem(
        name: 'Jeera Aloo',
        description: 'Spiced potatoes cooked with cumin seeds.',
        price: 110,
      ),
      MenuItem(
        name: 'Kadhai Paneer',
        description: 'Spicy and flavorful Indian cottage cheese dish.',
        price: 240,
      ),
      MenuItem(
        name: 'Kaju Paneer',
        description: 'Creamy paneer and cashew nut curry.',
        price: 260,
      ),
      MenuItem(
        name: 'Matar Paneer',
        description: 'Peas and paneer in creamy tomato curry.',
        price: 210,
      ),
      MenuItem(
        name: 'Mix Veg',
        description: 'Assorted vegetables stir-fried with aromatic spices.',
        price: 170,
      ),
      MenuItem(
        name: 'Mushroom Do Pyaza',
        description: 'Savory mushroom curry with double the onions.',
        price: 200,
      ),
      MenuItem(
        name: 'Mushroom Masala',
        description: 'Savory Indian dish with tender mushrooms in spiced gravy.',
        price: 200,
      ),
      MenuItem(
        name: 'Palak Corn',
        description: 'Spinach and corn curry with aromatic spices.',
        price: 220,
      ),
      MenuItem(
        name: 'Palak Paneer',
        description: 'Creamy spinach curry with paneer cheese cubes.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Bharta',
        description: 'Spiced mashed paneer with tomatoes and onions.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Butter Masala',
        description: 'Creamy tomato curry with Indian cottage cheese cubes.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Dopyaza',
        description: 'Paneer cooked with double the amount of onions.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Finger Masala',
        description: 'Indian paneer fingers in spicy tomato-based gravy.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Gulnar Special',
        description: 'Paneer dish with special spices and flavors.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Hyderabadi',
        description: 'Paneer in spicy Hyderabadi gravy, flavorful and creamy.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Hyderabadi Kofta',
        description: 'Paneer and potato dumplings in rich Hyderabadi gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Jalfarezi',
        description: 'Spicy Indian stir-fry with paneer, bell peppers, and onions.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Lababdar',
        description: 'Creamy Indian cottage cheese in rich tomato gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Lahori',
        description: 'Paneer cooked in spicy Lahori-style curry.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Lajawab',
        description: 'Creamy paneer in flavorful gravy with aromatic spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Malai Kofta',
        description: 'Creamy paneer dumplings in rich gravy.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Pasanda',
        description: 'Rich and creamy paneer in spiced tomato gravy.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Tikka Masala',
        description: 'Paneer in creamy tomato curry with Indian spices.',
        price: 300,
      ),
      MenuItem(
        name: 'Shahi Paneer',
        description: 'Creamy Indian paneer in rich, aromatic tomato-based sauce.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg Jalfrezi',
        description: 'Spicy mixed vegetable stir-fry with Indian spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Kadhai',
        description: 'Spicy mixed vegetable stir-fry with aromatic Indian spices.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Kolhapuri',
        description: 'Spicy mixed vegetable curry from Kolhapur, India.',
        price: 180,
      ),
    ],
  ),
  MenuCategory(
    name: 'Main Course (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Gulnaar Special',
        description: 'Chicken curry with special spices and herbs.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Kolhapuri',
        description: 'Spicy Indian chicken curry with aromatic Kolhapuri spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Nizami',
        description: 'Tender chicken cooked in rich, aromatic Indian spices.',
        price: 290,
      ),
      MenuItem(
        name: 'Murg Dawat Special',
        description: 'Spicy chicken curry with aromatic Indian spices.',
        price: 320,
      ),
      MenuItem(
        name: 'Murg Do Pyaza',
        description: 'Indian chicken curry with plenty of onions.',
        price: 260,
      ),
      MenuItem(
        name: 'Murg Hyderabadi',
        description: 'Spicy Hyderabadi chicken curry with aromatic flavors.',
        price: 260,
      ),
      MenuItem(
        name: 'Murg Kadhai',
        description: 'Spicy Indian chicken stir-fry with bell peppers and onions.',
        price: 260,
      ),
      MenuItem(
        name: 'Murg Kassa',
        description: 'Spicy Indian chicken curry with aromatic spices and herbs.',
        price: 220,
      ),
      MenuItem(
        name: 'Murg Korma',
        description: 'Creamy chicken curry with aromatic spices.',
        price: 280,
      ),
      MenuItem(
        name: 'Murg Latpat',
        description: 'Spicy chicken curry with aromatic Indian spices.',
        price: 220,
      ),
      MenuItem(
        name: 'Murg Makhni',
        description: 'Creamy butter chicken curry with tender chicken chunks.',
        price: 310,
      ),
      MenuItem(
        name: 'Murg Nawabi',
        description: 'Rich and aromatic chicken curry with royal flavors.',
        price: 320,
      ),
      MenuItem(
        name: 'Murg Punjabi',
        description: 'Spicy Punjabi chicken curry with rich flavors.',
        price: 290,
      ),
      MenuItem(
        name: 'Murg Reshmi Masala',
        description: 'Creamy chicken cooked with aromatic spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Murg Tikka Masala',
        description: 'Spiced grilled chicken in creamy tomato sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Murg Wali Handi',
        description: 'Tender chicken cooked in aromatic Indian spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Mutton Hyderabadi',
        description: 'Spicy Hyderabadi mutton curry with aromatic flavors.',
        price: 400,
      ),
      MenuItem(
        name: 'Mutton Kassa',
        description: 'Spicy Indian mutton curry with aromatic spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Mutton Keema Masala',
        description: 'Spiced minced mutton curry with aromatic Indian spices.',
        price: 360,
      ),
      MenuItem(
        name: 'Mutton Korma',
        description: 'Spiced mutton curry in creamy sauce.',
        price: 400,
      ),
      MenuItem(
        name: 'Mutton Roghan Josh',
        description: 'Spicy Indian mutton curry with aromatic spices.',
        price: 400,
      ),
    ],
  ),
  MenuCategory(
    name: 'Salad',
    items: [
      MenuItem(
        name: 'Green Salad',
        description: 'Fresh mix of greens, veggies, and dressing.',
        price: 50,
      ),
      MenuItem(
        name: 'Onion Salad',
        description: 'Refreshing salad with thinly sliced onions and tangy dressing.',
        price: 30,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dessert',
    items: [
      MenuItem(
        name: 'Shahi Phirni',
        description: 'Creamy Indian rice pudding with saffron and nuts.',
        price: 50,
      ),
    ],
  ),
];

const List<MenuCategory> chhoteNawabMenu = [
  MenuCategory(
    name: 'Soup (Veg)',
    items: [
      MenuItem(
        name: 'Clear Soup',
        description: 'A light and flavorful vegetable broth.',
        price: 110,
      ),
      MenuItem(
        name: 'Cream of Garlic',
        description: 'Rich, savory garlic soup, creamy and comforting.',
        price: 110,
      ),
      MenuItem(
        name: 'Cream of Onion',
        description: 'Rich, creamy, savory onion soup. A comforting and flavorful classic.',
        price: 110,
      ),
      MenuItem(
        name: 'Cream of Tomato',
        description: 'A classic, comforting, and creamy tomato soup.',
        price: 110,
      ),
      MenuItem(
        name: 'Hot & Sour Soup',
        description: 'Spicy, tangy, and savory vegetable soup.',
        price: 110,
      ),
      MenuItem(
        name: 'Lemon Coriander',
        description: 'Zesty, flavorful, and aromatic vegetarian soup with a citrusy kick.',
        price: 110,
      ),
      MenuItem(
        name: 'Manchow Soup',
        description: 'Spicy, savory, and tangy Indo-Chinese vegetable soup.',
        price: 110,
      ),
      MenuItem(
        name: 'Sweet Corn Soup',
        description: 'Warm, creamy, and comforting sweet corn soup, perfect for any meal.',
        price: 110,
      ),
      MenuItem(
        name: 'Wonton Soup',
        description: 'Savory broth with delicate dumplings, a comforting classic.',
        price: 130,
      ),
    ],
  ),
  MenuCategory(
    name: 'Soup (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Lung Fung Soup',
        description: 'Savory chicken soup with mushrooms and vegetables.',
        price: 150,
      ),
      MenuItem(
        name: 'Chicken Noodles Soup',
        description: 'Savory chicken noodle soup, a comforting and hearty classic.',
        price: 150,
      ),
      MenuItem(
        name: 'Clear Soup',
        description: 'Light, flavorful, and savory broth with vegetables.',
        price: 130,
      ),
      MenuItem(
        name: 'Cream of Garlic',
        description: 'Savory, aromatic cream soup with a rich garlic flavor.',
        price: 130,
      ),
      MenuItem(
        name: 'Cream of Onion',
        description: 'Rich, savory onion soup with a creamy, smooth texture.',
        price: 130,
      ),
      MenuItem(
        name: 'Hot & Sour Soup',
        description: 'Spicy, tangy, and savory soup with vegetables and meat.',
        price: 130,
      ),
      MenuItem(
        name: 'Lemon Coriander',
        description: 'Flavorful non-vegetarian soup with tangy lemon and fresh coriander.',
        price: 130,
      ),
      MenuItem(
        name: 'Manchow Soup',
        description: 'Spicy, savory, and tangy soup with vegetables and chicken.',
        price: 130,
      ),
      MenuItem(
        name: 'Sweet Corn Soup',
        description: 'Savory, non-vegetarian sweet corn soup.',
        price: 130,
      ),
      MenuItem(
        name: 'Talemein Soup',
        description: 'Noodle soup with vegetables and meat, savory and comforting.',
        price: 150,
      ),
      MenuItem(
        name: 'Tom-Yung Chicken Soup',
        description: 'Spicy, sour, and aromatic Thai chicken soup with herbs.',
        price: 150,
      ),
      MenuItem(
        name: 'Wonton Soup',
        description: 'Savory Wonton Soup: A classic, flavorful non-vegetarian delight.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Veg)',
    items: [
      MenuItem(
        name: 'American Corn Salt & Pepper',
        description: 'Sweet and savory corn with a hint of spice.',
        price: 210,
      ),
      MenuItem(
        name: 'Chilly Potato',
        description: 'Crispy fried potatoes tossed in a spicy, tangy sauce.',
        price: 190,
      ),
      MenuItem(
        name: 'Crispy Chilly Baby Corn',
        description: 'Crispy baby corn, chili-flavored, served as a vegetarian starter.',
        price: 230,
      ),
      MenuItem(
        name: 'French Fries',
        description: 'Crispy, golden potato sticks, perfectly salted.',
        price: 100,
      ),
      MenuItem(
        name: 'Golden Fried Baby Corn',
        description: 'Crispy fried baby corn, a delightful vegetarian starter.',
        price: 230,
      ),
      MenuItem(
        name: 'Mushroom Chilly',
        description: 'Spicy mushroom appetizer, flavorful and satisfying.',
        price: 230,
      ),
      MenuItem(
        name: 'Mushroom Manchurian',
        description: 'Spicy, fried mushroom balls in a savory, tangy sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Chilly',
        description: 'Spicy, tangy paneer appetizer.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Dragon',
        description: 'Spicy paneer appetizer, crispy and flavorful.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Honey Spicy',
        description: 'Spicy, honey-glazed paneer appetizer.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Manchurian',
        description: 'Spicy Indian-Chinese paneer, bell peppers, and onion in a savory sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Pakoda',
        description: 'Crispy fried paneer fritters, a popular Indian vegetarian starter.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Satay',
        description: 'Grilled paneer skewers, savory and lightly spiced.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg 65',
        description: 'Spicy, crispy, flavorful vegetarian appetizer from South India.',
        price: 240,
      ),
      MenuItem(
        name: 'Veg Cheese Bowl',
        description: 'A delightful vegetarian cheese bowl, perfect to start your meal.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg Manchurian',
        description: 'Spicy, fried vegetable balls in a savory sauce.',
        price: 180,
      ),
    ],
  ),
  MenuCategory(
    name: 'Momos',
    items: [
      MenuItem(
        name: 'Chicken Fried Momos',
        description: 'Delicious fried momos with savory chicken filling.',
        price: 150,
      ),
      MenuItem(
        name: 'Chicken Hot Garlic Momos',
        description: 'Spicy chicken dumplings with a kick of garlic.',
        price: 160,
      ),
      MenuItem(
        name: 'Chicken Pan Fried Momos',
        description: 'Delicious pan-fried chicken dumplings.',
        price: 160,
      ),
      MenuItem(
        name: 'Chicken Schezwan Momos',
        description: 'Spicy chicken dumplings, a flavorful Asian delight.',
        price: 160,
      ),
      MenuItem(
        name: 'Chicken Steam Momos',
        description: 'Delicious steamed chicken dumplings.',
        price: 140,
      ),
      MenuItem(
        name: 'Paneer Fried Momos',
        description: 'Delicious fried dumplings with a flavorful paneer filling.',
        price: 140,
      ),
      MenuItem(
        name: 'Paneer Hot Garlic Momos',
        description: 'Delicious paneer momos with a hot garlic kick.',
        price: 140,
      ),
      MenuItem(
        name: 'Paneer Pan Fried Momos',
        description: 'Delicious paneer momos, pan-fried to perfection.',
        price: 140,
      ),
      MenuItem(
        name: 'Paneer Schezwan Momos',
        description: 'Spicy paneer dumplings with a kick.',
        price: 140,
      ),
      MenuItem(
        name: 'Paneer Steam Momos',
        description: 'Steamed dumplings filled with savory paneer.',
        price: 130,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Non-Veg)',
    items: [
      MenuItem(
        name: 'Basil Garlic Chicken',
        description: 'Tender chicken infused with basil and garlic.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken 65',
        description: 'Spicy, deep-fried chicken appetizer, South Indian style.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Afghani',
        description: 'Creamy, mildly spiced, tender chicken.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken BBQ',
        description: 'Tender, smoky chicken, grilled to perfection, bursting with flavor.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Coriander Honey Crispy',
        description: 'Crispy chicken with coriander and honey.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Cream of Lollipop',
        description: 'Creamy chicken lollipops, a delicious non-vegetarian starter.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Crispy',
        description: 'Crispy fried chicken, perfectly seasoned, a delightful appetizer.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Dragon',
        description: 'Spicy, flavorful chicken dish with a kick.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Egg Wrap',
        description: 'Delicious chicken and egg in a savory wrap.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Gan-Powder',
        description: 'Spicy chicken appetizer, dry and flavorful.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Japanese Chilly',
        description: 'Spicy chicken with Japanese-inspired flavors.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Korean Pan Fried',
        description: 'Savory pan-fried Korean chicken.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Lat Me Kai',
        description: 'Tender chicken stir-fried with Asian spices.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Lollipop',
        description: 'Crispy fried chicken drumettes, a popular appetizer.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Majestic',
        description: 'Spicy, tangy, deep-fried chicken appetizer from South India.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Manchurian',
        description: 'Sweet, spicy, and savory Indo-Chinese chicken dish.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Mongolian',
        description: 'Tender chicken, rich Mongolian sauce, savory and slightly sweet.',
        price: 310,
      ),
      MenuItem(
        name: 'Chicken Pakoda',
        description: 'Crispy, spiced chicken fritters, perfect for a flavorful appetizer.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Pan Mexican Cheese',
        description: 'Savory chicken with Mexican cheese, cooked in a pan.',
        price: 350,
      ),
      MenuItem(
        name: 'Chicken Salt n Pepper',
        description: 'Savory, crispy chicken with a peppery kick.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Satay',
        description: 'Grilled chicken skewers with a flavorful peanut sauce.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Schezwan',
        description: 'Spicy Indo-Chinese chicken starter with bold Schezwan flavors.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Stick',
        description: 'Savory non-vegetarian chicken stick, perfect for a delicious starter.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Teriyaki',
        description: 'Savory grilled chicken with a sweet and tangy teriyaki glaze.',
        price: 320,
      ),
      MenuItem(
        name: 'Deep Crispy Prawn',
        description: 'Crispy prawns, perfectly deep-fried to a golden crisp.',
        price: 340,
      ),
      MenuItem(
        name: 'Dry Chicken Chilly',
        description: 'Spicy, flavorful chicken starter.',
        price: 240,
      ),
      MenuItem(
        name: 'Dry Chicken Fry',
        description: 'Tender chicken, crispy fried, seasoned to perfection.',
        price: 240,
      ),
      MenuItem(
        name: 'Dry Fish Chilly',
        description: 'Spicy, savory, and flavorful dry fish appetizer.',
        price: 320,
      ),
      MenuItem(
        name: 'Dry Fish Fry',
        description: 'Savory, crispy fried fish, perfect as a non-vegetarian appetizer.',
        price: 320,
      ),
      MenuItem(
        name: 'Dry Prawn Chilly',
        description: 'Spicy, crispy prawns, a flavorful non-vegetarian starter.',
        price: 340,
      ),
      MenuItem(
        name: 'Dry Prawn Fry',
        description: 'Spicy, crispy prawns, a delicious non-vegetarian starter.',
        price: 340,
      ),
      MenuItem(
        name: 'Fish Kurkure',
        description: 'Crispy battered fish, a delightful non-vegetarian starter.',
        price: 320,
      ),
      MenuItem(
        name: 'Heart of Rourkela',
        description: 'Flavorful non-vegetarian starter, Heart of Rourkela.',
        price: 320,
      ),
      MenuItem(
        name: 'Hunan Chicken',
        description: 'Spicy, savory chicken with vegetables.',
        price: 300,
      ),
      MenuItem(
        name: 'Korean Chicken Tacos',
        description: 'Savory Korean chicken in a taco, bursting with vibrant flavors.',
        price: 380,
      ),
      MenuItem(
        name: 'Red Pepper Chicken',
        description: 'Savory chicken with vibrant red pepper, a zesty and flavorful starter.',
        price: 280,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese Starter Dry',
    items: [
      MenuItem(
        name: 'Chicken Cheese Ball',
        description: 'Crispy chicken and cheese appetizer, perfect for a dry starter.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Gold Coin',
        description: 'Crispy fried chicken appetizer, perfect for sharing.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Popcorn',
        description: 'Crispy, bite-sized chicken pieces, perfect for a quick snack.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Strip',
        description: 'Crispy, tender chicken strips, perfect for a quick bite.',
        price: 240,
      ),
      MenuItem(
        name: 'Crispy Prawn',
        description: 'Crispy prawns, a flavorful Chinese starter.',
        price: 360,
      ),
      MenuItem(
        name: 'Fish Finger',
        description: 'Crispy fried fish fingers, perfect for a starter.',
        price: 310,
      ),
      MenuItem(
        name: 'Fish n Chips',
        description: 'Golden fried fish and chips, a classic comfort food.',
        price: 350,
      ),
      MenuItem(
        name: 'Panko Chicken',
        description: 'Crispy, golden-fried chicken with a perfect panko crust.',
        price: 260,
      ),
      MenuItem(
        name: 'Prawn Golden Fried',
        description: 'Crispy, golden-fried prawns, a delightful Chinese starter.',
        price: 340,
      ),
    ],
  ),
  MenuCategory(
    name: 'Noodles',
    items: [
      MenuItem(
        name: 'Chicken Basket Noodles',
        description: 'Delicious chicken noodles in a basket.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Burn Garlic Noodles',
        description: 'Spicy chicken noodles with burnt garlic flavor.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Chilly Garlic Noodles',
        description: 'Spicy chicken noodles with garlic.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Hakka Noodles',
        description: 'Flavorful chicken noodles, a popular and satisfying dish.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Hong Kong Noodles',
        description: 'Savory Chicken Hong Kong Noodles: a delicious and authentic taste experience.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Malaysian Noodles',
        description: 'Savory chicken and noodles with Malaysian flavors.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Mangolian Noodles',
        description: 'Savory chicken, noodles, and Mongolian flavors.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Pad Thai Noodles',
        description: 'Classic Thai stir-fried noodles with chicken, peanuts, and vegetables.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Schezwan Noodles',
        description: 'Spicy chicken noodles with a bold Schezwan flavor.',
        price: 210,
      ),
      MenuItem(
        name: 'Veg Burn Garlic Noodles',
        description: 'Savory noodles with garlic and vegetables, perfectly charred.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Chilly Garlic Noodles',
        description: 'Spicy, garlicky noodles with vegetables.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Hakka Noodles',
        description: 'Savory stir-fried noodles with crisp vegetables.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Hong Kong Noodles',
        description: 'Delicious vegetarian Hong Kong style noodles.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Malaysian Noodles',
        description: 'Delicious Malaysian noodles with vegetables, a flavorful and satisfying meal.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Mangolian Noodles',
        description: 'Flavorful Mongolian noodles with assorted vegetables.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Pad Thai Noodles',
        description: 'Delicious vegetarian Pad Thai noodles with fresh vegetables.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Schezwan Noodles',
        description: 'Spicy, flavorful noodles with vegetables in Schezwan sauce.',
        price: 180,
      ),
    ],
  ),
  MenuCategory(
    name: 'Fried Rice',
    items: [
      MenuItem(
        name: 'Chicken Butter Garlic Fried Rice',
        description: 'Flavorful fried rice with chicken, butter, and garlic.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Chilly Garlic Fried Rice',
        description: 'Savory fried rice with chicken, chili, and garlic.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Hong Kong Fried Rice',
        description: 'Savory fried rice with tender chicken, Hong Kong style.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Hot Garlic Fried Rice',
        description: 'Spicy chicken and garlic infused fried rice.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Lemon Coriander Fried Rice',
        description: 'Flavorful chicken fried rice with lemon and coriander notes.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Schezwan Fried Rice',
        description: 'Spicy chicken fried rice with Schezwan flavor.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Traditional Fried Rice',
        description: 'Classic chicken fried rice, a savory and satisfying meal.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Butter Garlic Fried Rice',
        description: 'Flavorful fried rice with butter and garlic, vegetarian.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Chilly Garlic Fried Rice',
        description: 'Spicy garlic-infused fried rice with assorted vegetables.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Hong Kong Fried Rice',
        description: 'Flavorful vegetarian fried rice with a Hong Kong twist.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Hot Garlic Fried Rice',
        description: 'Flavorful fried rice with hot garlic and vegetables.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Lemon Coriander Fried Rice',
        description: 'Flavorful fried rice with lemon and coriander.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Schezwan Fried Rice',
        description: 'Spicy, flavorful, and savory vegetarian fried rice.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Traditional Fried Rice',
        description: 'Classic vegetable fried rice, a timeless and flavorful comfort dish.',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese Main Course (Veg)',
    items: [
      MenuItem(
        name: 'Mushroom Butter Garlic',
        description: 'Flavorful mushrooms in a rich, garlicky butter sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Mushroom Chilly',
        description: 'Spicy, savory mushrooms in a rich Chinese sauce.',
        price: 250,
      ),
      MenuItem(
        name: 'Mushroom Hot Garlic',
        description: 'Spicy garlic mushrooms, a flavorful Chinese vegetarian main course.',
        price: 250,
      ),
      MenuItem(
        name: 'Mushroom Manchurian',
        description: 'Savory, deep-fried mushroom fritters in a tangy, spicy sauce.',
        price: 250,
      ),
      MenuItem(
        name: 'Mushroom Senghai',
        description: 'Delicious Chinese mushroom dish.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Butter Garlic',
        description: 'Rich, creamy Indian paneer dish with garlic and buttery sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Chily',
        description: 'Spicy, flavorful Indian cheese in a vibrant Indo-Chinese sauce.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Hot Garlic',
        description: 'Spicy paneer in a flavorful garlic sauce.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Manchurian',
        description: 'Spicy Indo-Chinese paneer dish with rich gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Senghai',
        description: 'Spicy Indian cheese dish with vegetables.',
        price: 260,
      ),
      MenuItem(
        name: 'Veg Manchurian',
        description: 'Spicy, fried vegetable balls in a tangy, savory sauce.',
        price: 210,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese Main Course (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Butter Garlic',
        description: 'Savory chicken in creamy butter garlic sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Chilly',
        description: 'Spicy, stir-fried chicken with peppers and onions.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Hot Garlic',
        description: 'Spicy chicken dish with a rich garlic flavor.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Manchurian',
        description: 'Spicy, tangy, Indo-Chinese fried chicken with gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Schezwan',
        description: 'Spicy Indo-Chinese chicken dish with fiery Schezwan sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Shanghai',
        description: 'Spicy, flavorful chicken with a Shanghai twist.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Salad Papad',
    items: [
      MenuItem(
        name: 'Dried Papad',
        description: 'Crispy, thin, dried lentil or rice wafer, often spiced.',
        price: 20,
      ),
      MenuItem(
        name: 'Fried Papad',
        description: 'Crispy, deep-fried lentil cracker, perfect as a snack or accompaniment.',
        price: 20,
      ),
      MenuItem(
        name: 'Green Salad',
        description: 'Fresh mixed greens with a light dressing.',
        price: 60,
      ),
      MenuItem(
        name: 'Masala Papad',
        description: 'Crispy roasted lentil cracker topped with onion, tomato, and spices.',
        price: 60,
      ),
      MenuItem(
        name: 'Mix Raita',
        description: 'Refreshing yogurt with mixed vegetables, a perfect cooling side.',
        price: 100,
      ),
      MenuItem(
        name: 'Onion Salad',
        description: 'Fresh, crisp onion salad, a perfect accompaniment to any meal.',
        price: 40,
      ),
      MenuItem(
        name: 'Plain Curd',
        description: 'Simple, refreshing, and creamy yogurt, perfect with meals or on its own.',
        price: 70,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoor',
    items: [
      MenuItem(
        name: 'Afghani Tandoori',
        description: 'Grilled chicken, yogurt, spices, tender and flavorful.',
        price: 280,
      ),
      MenuItem(
        name: 'Angaara Tangdi Kebab',
        description: 'Smoky, flavorful chicken drumsticks, charred to perfection.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Achari Tikka',
        description: 'Flavorful chicken marinated in pickling spices, cooked in a tandoor.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Afghani Tikka',
        description: 'Creamy, grilled chicken with rich spices.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Al-Faham',
        description: 'Spicy, grilled chicken, Arabic style, tender and flavorful.',
        price: 500,
      ),
      MenuItem(
        name: 'Chicken Alishaan Tikka',
        description: 'Chicken marinated in spices and yogurt, grilled in a tandoor.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Angaara Tikka',
        description: 'Spicy, smoky grilled chicken.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Banjara Tikka',
        description: 'Spicy, succulent chicken tikka with aromatic flavors.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Cheese Tikka',
        description: 'Tender chicken and cheese, spiced and grilled in a tandoor.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Firdausi Roll Tikka',
        description: 'Flavorful chicken tikka roll, perfect for a quick and tasty meal.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Gilafi Kebab',
        description: 'Spiced minced chicken skewers, grilled to perfection.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Haryali Tikka',
        description: 'Tender chicken, marinated in herbs, grilled in a tandoor.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Kali Mirch Tikka',
        description: 'Chicken tikka with a peppery, creamy marinade.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Lahori Tikka',
        description: 'Flavorful tandoor-cooked chicken, marinated in traditional Lahori spices.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Malai Tikka',
        description: 'Tender, creamy chicken, grilled in a tandoor.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Nawab Spl. Tandoori',
        description: 'Special Tandoori chicken, rich and flavorful, fit for a Nawab.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Nawab Spl. Tangdi',
        description: 'Tender, spiced chicken drumsticks, perfect for a flavorful meal.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Reshmi Tikka',
        description: 'Tender, creamy chicken tikka, mildly spiced and flavorful.',
        price: 340,
      ),
      MenuItem(
        name: 'Chicken Sashlick Tikka',
        description: 'Succulent chicken tikka, grilled with peppers and onions.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Seekh Kebab',
        description: 'Grilled minced chicken skewers, tender and flavorful.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Tikka',
        description: 'Grilled chicken pieces, marinated in spices and yogurt, cooked in tandoor.',
        price: 280,
      ),
      MenuItem(
        name: 'Gulmohar Tangdi Kebab',
        description: 'Tender chicken kebabs, marinated and cooked in a tandoor.',
        price: 300,
      ),
      MenuItem(
        name: 'Noorani Chicken Tikka',
        description: 'Tender, flavorful chicken tikka from the Tandoor section.',
        price: 360,
      ),
      MenuItem(
        name: 'Peshawari Tandoor',
        description: 'Delicious Tandoor-cooked meat, subtly spiced and incredibly tender.',
        price: 280,
      ),
      MenuItem(
        name: 'Sikandari Chicken Tikka',
        description: 'Flavorful chicken marinated and cooked in a tandoor.',
        price: 300,
      ),
      MenuItem(
        name: 'Sikandari Tangdi Kebab',
        description: 'Tandoor-cooked, flavorful chicken drumsticks.',
        price: 300,
      ),
      MenuItem(
        name: 'Tandoori Chicken',
        description: 'Chicken marinated in yogurt and spices, cooked in a tandoor.',
        price: 250,
      ),
      MenuItem(
        name: 'Tandoori Chicken (Desi)',
        description: 'Flavorful, traditional Indian chicken cooked in a tandoor.',
        price: 850,
      ),
      MenuItem(
        name: 'Tangdi Kebab',
        description: 'Succulent grilled chicken drumsticks, rich in flavor.',
        price: 280,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoor Fish',
    items: [
      MenuItem(
        name: 'Fish Achari Tikka',
        description: 'Flavorful fish tikka, marinated in pickling spices and cooked in a tandoor.',
        price: 370,
      ),
      MenuItem(
        name: 'Fish Angaara Tikka',
        description: 'Smoky, flavorful tandoor-cooked fish.',
        price: 370,
      ),
      MenuItem(
        name: 'Fish Peshawari Tikka',
        description: 'Flavorful tandoor-cooked fish, marinated with aromatic spices.',
        price: 380,
      ),
      MenuItem(
        name: 'Fish Tikka',
        description: 'Fish Tikka: Tandoor Fish, a delicious and flavorful Indian dish.',
        price: 360,
      ),
      MenuItem(
        name: 'Pomfret Fish Tandoori',
        description: 'Flavorful Pomfret fish, marinated and cooked in a traditional tandoor.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoor Prawn',
    items: [
      MenuItem(
        name: 'Prawn Achari',
        description: 'Spicy, tangy prawns, marinated and cooked in a tandoor.',
        price: 390,
      ),
      MenuItem(
        name: 'Prawn Tandoori',
        description: 'Grilled prawns marinated in yogurt and spices, cooked in a tandoor.',
        price: 380,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoor Paneer & Mushroom',
    items: [
      MenuItem(
        name: 'Moti Mushroom',
        description: 'Mushroom dish from tandoor, a flavorful vegetarian delight.',
        price: 240,
      ),
      MenuItem(
        name: 'Mushroom Stuffing',
        description: 'Tandoor Paneer & Mushroom with savory Mushroom Stuffing.',
        price: 250,
      ),
      MenuItem(
        name: 'Mushroom Tandoori',
        description: 'Flavorful tandoor-cooked mushrooms.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Achari Tikka',
        description: 'Spicy marinated paneer and mushroom tikka, cooked in a tandoor.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Lahori Tikka',
        description: 'Flavorful grilled paneer, a delightful Tandoor specialty.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Malai Tikka',
        description: 'Grilled cottage cheese with creamy marinade, a flavorful vegetarian delight.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Peshawari Tikka',
        description: 'Grilled cottage cheese and mushroom tikka, rich and flavorful.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Pudina Tikka',
        description: 'Flavorful paneer and mushroom tikka with a minty twist.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Tikka',
        description: 'Grilled Indian cheese marinated in spices, cooked in a tandoor.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Zafrani Tikka',
        description: 'Grilled cottage cheese and mushroom tikka, with saffron flavor.',
        price: 290,
      ),
    ],
  ),
  MenuCategory(
    name: 'Naan Roti',
    items: [
      MenuItem(
        name: 'Butter Naan',
        description: 'Soft, fluffy, and flavorful Indian bread, perfect with any meal.',
        price: 60,
      ),
      MenuItem(
        name: 'Cheese Naan',
        description: 'Delicious bread filled with melted cheese.',
        price: 90,
      ),
      MenuItem(
        name: 'Chicken Keema Kulcha',
        description: 'Flavorful chicken and spiced bread, a delicious Indian specialty.',
        price: 100,
      ),
      MenuItem(
        name: 'Chicken Keema Naan',
        description: 'Delicious naan bread filled with savory minced chicken.',
        price: 120,
      ),
      MenuItem(
        name: 'Garlic Cheese Naan',
        description: 'Flavorful naan with garlic and cheese, a delightful bread.',
        price: 110,
      ),
      MenuItem(
        name: 'Garlic Naan',
        description: 'Flavorful, soft flatbread infused with garlic.',
        price: 80,
      ),
      MenuItem(
        name: 'Lachha Paratha',
        description: 'Flaky, layered Indian bread, perfect with curries.',
        price: 60,
      ),
      MenuItem(
        name: 'Masala Kulcha',
        description: 'Leavened flatbread stuffed with spiced potatoes and paneer, baked in a tandoor.',
        price: 70,
      ),
      MenuItem(
        name: 'Methi Paratha',
        description: 'A flavorful flatbread, Methi Paratha is part of the Naan Roti section.',
        price: 70,
      ),
      MenuItem(
        name: 'Mutton Keema Kulcha',
        description: 'Flavorful spiced minced mutton stuffed in leavened bread.',
        price: 120,
      ),
      MenuItem(
        name: 'Mutton Keema Naan',
        description: 'Delicious naan bread stuffed with flavorful minced mutton.',
        price: 140,
      ),
      MenuItem(
        name: 'Paneer Kulcha',
        description: 'Soft leavened bread, stuffed with spiced Indian cheese.',
        price: 70,
      ),
      MenuItem(
        name: 'Plain Naan',
        description: 'Soft, fluffy, and traditional Indian flatbread, perfect for any meal.',
        price: 45,
      ),
      MenuItem(
        name: 'Roomali Butter Roti',
        description: 'Thin, soft, handkerchief-like bread, lightly buttered.',
        price: 50,
      ),
      MenuItem(
        name: 'Roomali Roti',
        description: 'Thin, soft, and flexible Indian bread, cooked on an inverted griddle.',
        price: 40,
      ),
      MenuItem(
        name: 'Tandoori Butter Roti',
        description: 'Soft, flavorful Indian bread, perfect with curries.',
        price: 25,
      ),
      MenuItem(
        name: 'Tandoori Roti',
        description: 'Indian bread cooked in a tandoor oven.',
        price: 20,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rice / Biryani',
    items: [
      MenuItem(
        name: 'Chicken Dum Biryani',
        description: 'Flavorful chicken and rice, slow-cooked to perfection.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Dum Special Biryani',
        description: 'Flavorful chicken and rice, a special biryani delight.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Hyderabadi Dum Biryani',
        description: 'Flavorful chicken and rice, slow-cooked to perfection.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Tikka Biryani',
        description: 'Spicy chicken and rice, a flavorful Indian classic.',
        price: 280,
      ),
      MenuItem(
        name: 'Dum Biryani Rice',
        description: 'Flavorful rice dish with aromatic spices.',
        price: 120,
      ),
      MenuItem(
        name: 'Egg Dum Biryani',
        description: 'Flavorful basmati rice, eggs, and aromatic spices cooked to perfection.',
        price: 160,
      ),
      MenuItem(
        name: 'Jeera Rice',
        description: 'Fragrant basmati rice infused with cumin seeds.',
        price: 120,
      ),
      MenuItem(
        name: 'Kashmiri Pulao',
        description: 'Fragrant rice dish with nuts, fruits, and aromatic spices.',
        price: 220,
      ),
      MenuItem(
        name: 'Mutton Dum Biryani',
        description: 'Mutton Dum Biryani: Fragrant basmati rice, tender mutton, and aromatic spices.',
        price: 220,
      ),
      MenuItem(
        name: 'Mutton Dum Special Biryani',
        description: 'Flavorful mutton and rice, slow-cooked to perfection.',
        price: 320,
      ),
      MenuItem(
        name: 'Mutton Hyderabadi Biryani',
        description: 'Fragrant rice with tender mutton, rich spices, and aromatic flavors.',
        price: 300,
      ),
      MenuItem(
        name: 'Prawn Biryani',
        description: 'Fragrant rice dish with succulent prawns and aromatic spices.',
        price: 340,
      ),
      MenuItem(
        name: 'Steam Rice',
        description: 'Fluffy, aromatic steamed rice, a perfect side dish.',
        price: 80,
      ),
      MenuItem(
        name: 'Tandoori Biryani',
        description: 'Flavorful Tandoori Biryani: aromatic basmati rice, tender meat, and rich spices.',
        price: 240,
      ),
      MenuItem(
        name: 'Tangadi Biryani',
        description: 'Flavorful chicken and rice dish.',
        price: 260,
      ),
      MenuItem(
        name: 'Veg Dum Biryani',
        description: 'Fragrant, spiced basmati rice and vegetables cooked to perfection.',
        price: 180,
      ),
    ],
  ),
  MenuCategory(
    name: 'Indian Veg',
    items: [
      MenuItem(
        name: 'Corn Matar Methi Masala',
        description: 'Flavorful blend of corn, peas, and fenugreek in a rich masala.',
        price: 240,
      ),
      MenuItem(
        name: 'Kashmiri Aalu Dum',
        description: 'Spicy potato curry, a flavorful Kashmiri delicacy.',
        price: 220,
      ),
      MenuItem(
        name: 'Matar Aalu Gobi Masala',
        description: 'Peas, potato, and cauliflower in a spiced Indian curry.',
        price: 220,
      ),
      MenuItem(
        name: 'Mix Veg',
        description: 'A delightful blend of fresh Indian vegetables.',
        price: 230,
      ),
      MenuItem(
        name: 'Mushroom Butter Masala',
        description: 'Rich, creamy mushroom curry, a classic Indian vegetarian delight.',
        price: 230,
      ),
      MenuItem(
        name: 'Mushroom Do Pyaza',
        description: 'A delicious Indian vegetarian dish with mushrooms and onions.',
        price: 220,
      ),
      MenuItem(
        name: 'Mushroom Kadhai',
        description: 'Spicy mushroom dish with bell peppers in a rich gravy.',
        price: 230,
      ),
      MenuItem(
        name: 'Mushroom Kolhapuri',
        description: 'Spicy Indian mushroom curry, a flavorful vegetarian delight from Kolhapur.',
        price: 220,
      ),
      MenuItem(
        name: 'Mushroom Malai Curry',
        description: 'Creamy mushroom curry with a rich, aromatic sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Mushroom Masala',
        description: 'A creamy, spicy, and flavorful Indian mushroom curry.',
        price: 220,
      ),
      MenuItem(
        name: 'Mushroom Matar Masala',
        description: 'Mushrooms and peas in a rich, spicy Indian curry.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Bharta',
        description: 'Smoked, mashed paneer with spices and vegetables.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Bhurji',
        description: 'Scrambled paneer, onions, tomatoes, and spices. Rich, flavorful, and vegetarian.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Butter Masala',
        description: 'Creamy Indian cottage cheese curry, rich and flavorful.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Do Piaza',
        description: 'Flavorful paneer dish with onions, spices, and a rich gravy.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Hyderabadi',
        description: 'A rich, creamy Indian paneer curry with aromatic spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Kadhai',
        description: 'Spicy Indian paneer dish with bell peppers and onions.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Kofta Curry',
        description: 'Soft paneer dumplings in a rich, flavorful curry.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Kofta Masala',
        description: 'Creamy paneer and potato dumplings in a rich, spiced gravy.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Kolhapuri',
        description: 'Spicy Indian paneer curry with rich, aromatic flavors.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Lababdar',
        description: 'Rich, creamy, flavorful Indian cheese curry with a hint of spice.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Malai Kofta',
        description: 'Soft paneer and potato dumplings in a rich, creamy sauce.',
        price: 310,
      ),
      MenuItem(
        name: 'Paneer Matar Masala',
        description: 'Indian vegetarian dish with paneer and peas in a spicy gravy.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Mushroom Simla Mirch',
        description: 'Cottage cheese, mushrooms, and bell peppers in a rich Indian curry.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Shahi Masala',
        description: 'Creamy Indian cottage cheese curry, rich and mildly spiced.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Tikka Masala',
        description: 'Creamy, spiced Indian cheese curry.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg Ashiana',
        description: 'Delicious Indian vegetarian curry with mixed vegetables.',
        price: 250,
      ),
      MenuItem(
        name: 'Veg Chatpati Sabzi',
        description: 'Flavorful Indian vegetable medley, tangy and spicy.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Dopiaza',
        description: 'Flavorful Indian vegetarian dish with double the onions.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Jalfrezi',
        description: 'Mixed vegetables in spicy tomato gravy, a popular Indian dish.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Kadhai',
        description: 'A flavorful Indian vegetarian dish cooked in a kadhai.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Kofta Curry',
        description: 'Delicious vegetable dumplings in a rich, flavorful curry.',
        price: 260,
      ),
      MenuItem(
        name: 'Veg Kofta Masala',
        description: 'Vegetable dumplings in a rich, creamy, and spicy Indian gravy.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg Kolhapuri',
        description: 'Spicy mixed vegetable curry from Kolhapur, India.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Makhani',
        description: 'Rich, creamy Indian vegetable curry.',
        price: 240,
      ),
      MenuItem(
        name: 'Veg Malai Kofta',
        description: 'Creamy vegetable kofta in a rich, mild gravy.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Navratan Korma',
        description: 'Rich, creamy vegetable curry with nine jewels, mild and aromatic.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Shabnam',
        description: 'Creamy mixed vegetable curry with mushrooms, paneer, and rich gravy.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Indian Non-Veg',
    items: [
      MenuItem(
        name: 'Chicken Akbari Tandoori',
        description: 'Flavorful, marinated chicken, grilled to perfection in a tandoor.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Bhuna',
        description: 'Chicken Bhuna: A rich, flavorful Indian chicken curry.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Butter Masala',
        description: 'Creamy, rich, and flavorful chicken in a buttery tomato sauce.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Curry',
        description: 'A flavorful and aromatic chicken dish with a rich, spicy gravy.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Dahi Wala',
        description: 'Chicken Dahi Wala: Creamy, tangy, yogurt-based chicken curry.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Do Paiaza',
        description: 'A flavorful Indian chicken curry with double the onions.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Hyderabadi',
        description: 'Fragrant, spicy chicken curry from Hyderabad, rich in flavor.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Kadhai',
        description: 'Spicy chicken dish with bell peppers and tomatoes.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Kurchan',
        description: 'A spicy, flavorful Indian chicken dish, cooked on a griddle.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Lababdaar',
        description: 'Rich, creamy, and flavorful Indian chicken curry.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Lahori Masala',
        description: 'A rich, flavorful, and aromatic Indian chicken curry.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Latpat',
        description: 'Chicken Latpat: A flavorful Indian non-vegetarian chicken dish.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Makhan Wala',
        description: 'Creamy, rich tomato-based chicken curry.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Methi Malai',
        description: 'Creamy fenugreek chicken, rich and flavorful.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Nizami',
        description: 'A rich, creamy, and flavorful chicken curry from Nizami cuisine.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Patiala',
        description: 'Rich, creamy, and flavorful Indian chicken curry.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Pepper Fry',
        description: 'Spicy Indian non-vegetarian chicken dish with bold pepper flavor.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Pepper Fry Masala',
        description: 'Spicy, aromatic chicken stir-fry with black pepper.',
        price: 350,
      ),
      MenuItem(
        name: 'Chicken Punjabi',
        description: 'Flavorful chicken curry with aromatic spices, a true taste of Punjab.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Rara Masala',
        description: 'Spicy, rich chicken curry with aromatic whole spices.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Tangdi Masala',
        description: 'Flavorful Indian chicken drumsticks with rich, aromatic masala.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Tikka Masala',
        description: 'Creamy, spiced chicken in a rich tomato sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Mutton Curry',
        description: 'Savory Indian non-vegetarian curry with tender mutton pieces in spicy gravy.',
        price: 340,
      ),
      MenuItem(
        name: 'Mutton Dahi Wala',
        description: 'Flavorful mutton curry with yogurt, tender and aromatic.',
        price: 360,
      ),
      MenuItem(
        name: 'Mutton Do Pyaza',
        description: 'A rich, flavorful Indian mutton curry with onions.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Kadhai',
        description: 'Spicy, rich, and flavorful Indian lamb curry.',
        price: 360,
      ),
      MenuItem(
        name: 'Mutton Keema Masala',
        description: 'Spicy minced mutton curry, a flavorful Indian non-vegetarian delight.',
        price: 360,
      ),
      MenuItem(
        name: 'Mutton Khada Masala',
        description: 'Succulent mutton cooked in a rich, aromatic Indian spice blend.',
        price: 380,
      ),
      MenuItem(
        name: 'Mutton Kolhapuri',
        description: 'Spicy, rich mutton curry from Kolhapur, India.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Rara Masala',
        description: 'Spicy, rich mutton curry with minced meat and whole spices.',
        price: 390,
      ),
      MenuItem(
        name: 'Mutton Roghanjosh',
        description: 'Aromatic, tender lamb in a rich, flavorful Kashmiri curry.',
        price: 370,
      ),
      MenuItem(
        name: 'Prawn Butter Masala',
        description: 'Delicious prawns cooked in a rich, buttery, and aromatic masala.',
        price: 360,
      ),
      MenuItem(
        name: 'Prawn Curry',
        description: 'Spicy, flavorful, and aromatic Prawn Curry, a seafood delight.',
        price: 330,
      ),
      MenuItem(
        name: 'Prawn Kadhai',
        description: 'Spicy prawn curry, a popular Indian non-vegetarian dish.',
        price: 340,
      ),
      MenuItem(
        name: 'Prawn Malai Curry',
        description: 'Creamy coconut prawn curry, a Bengali delicacy.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Arabian Mandi',
    items: [
      MenuItem(
        name: 'Chicken',
        description: 'Arabian Mandi Chicken: Aromatic, tender, traditional.',
        price: 350,
      ),
      MenuItem(
        name: 'Fish',
        description: 'Delicious Arabian Mandi style fish.',
        price: 350,
      ),
      MenuItem(
        name: 'Juicy Chicken',
        description: 'Juicy chicken, perfectly cooked and tender.',
        price: 370,
      ),
      MenuItem(
        name: 'Juicy Mutton',
        description: 'Tender, succulent mutton, bursting with flavor.',
        price: 390,
      ),
      MenuItem(
        name: 'Mutton',
        description: 'Tender, aromatic mutton, slow-cooked with rice and spices.',
        price: 370,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dessert',
    items: [
      MenuItem(
        name: 'Caramel Custard',
        description: 'Sweet, creamy, rich, and smooth dessert with a caramel topping.',
        price: 80,
      ),
      MenuItem(
        name: 'Darshan',
        description: 'Sweet fried dough, a delightful and popular dessert.',
        price: 110,
      ),
      MenuItem(
        name: 'Firni',
        description: 'Creamy rice pudding, subtly sweet with fragrant spices.',
        price: 50,
      ),
    ],
  ),
];

const List<MenuCategory> zumZumMenu = [
  MenuCategory(
    name: 'Biryani',
    items: [
      MenuItem(
        name: 'Hyderabadi Chicken Dum Biryani',
        description: 'Spicy marinated chicken and aromatic rice layered and slow-cooked.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Dum Biryani',
        description: 'Spiced vegetables and rice layered and cooked, Indian style.',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'Twister',
    items: [
      MenuItem(
        name: 'Chicken Twister',
        description: 'Savory chicken wrap with vegetables and sauces. Contains egg.',
        price: 100,
      ),
      MenuItem(
        name: 'Paneer Twister',
        description: 'Spicy, crispy wrap filled with Indian cottage cheese. Vegetarian.',
        price: 100,
      ),
    ],
  ),
  MenuCategory(
    name: 'Sandwich',
    items: [
      MenuItem(
        name: 'Chicken Cheese',
        description: 'Grilled chicken breast topped with melted cheese.',
        price: 130,
      ),
      MenuItem(
        name: 'Paneer Cheese',
        description: 'Soft, cubed Indian cheese, often used in vegetarian curries.',
        price: 130,
      ),
    ],
  ),
  MenuCategory(
    name: 'Crispy',
    items: [
      MenuItem(
        name: 'Chicken Burger',
        description: 'Grilled chicken patty in a bun with veggies and sauce.',
        price: 100,
      ),
      MenuItem(
        name: 'Chicken Cheese Burger',
        description: 'Juicy chicken patty, melted cheese in a soft bun.',
        price: 120,
      ),
      MenuItem(
        name: 'Chicken Lollipop',
        description: 'Spicy, deep-fried chicken wings shaped like lollipops.',
        price: 140,
      ),
      MenuItem(
        name: 'Chicken Popcorn',
        description: 'Bite-sized, crispy fried chicken pieces. Contains egg.',
        price: 120,
      ),
      MenuItem(
        name: 'Chicken Strips',
        description: 'Crispy, breaded chicken pieces, often served with dipping sauce.',
        price: 120,
      ),
      MenuItem(
        name: 'Chicken Wings',
        description: 'Spicy, crispy fried chicken wings, perfect for a savory snack.',
        price: 120,
      ),
      MenuItem(
        name: 'Paneer Burger',
        description: 'Indian-style burger with paneer cheese filling, vegetarian-friendly.',
        price: 100,
      ),
      MenuItem(
        name: 'Paneer Cheese Burger',
        description: 'Cheese burger with Indian paneer patty, veggies, and sauces.',
        price: 120,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rolls',
    items: [
      MenuItem(
        name: 'Chicken Egg Cheese Roll',
        description: 'Cheesy chicken roll filled with egg. Contains egg.',
        price: 100,
      ),
      MenuItem(
        name: 'Chicken Egg Roll',
        description: 'Crispy roll filled with chicken and vegetables, contains egg.',
        price: 80,
      ),
      MenuItem(
        name: 'Chicken Malai Tikka Cheese Roll',
        description: 'Spiced chicken tikka and cheese rolled in bread. Contains egg.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Malai Tikka Roll',
        description: 'Grilled chicken chunks in creamy sauce, wrapped in flatbread.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Tikka Cheese Roll',
        description: 'Spicy chicken tikka with cheese in a savory roll.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Tikka Roll',
        description: 'Spicy grilled chicken in a wrap, Indian spices. Contains egg.',
        price: 180,
      ),
      MenuItem(
        name: 'Double Egg Cheese Roll',
        description: 'Cheesy roll stuffed with two eggs. Contains egg.',
        price: 90,
      ),
      MenuItem(
        name: 'Double Egg Chicken Cheese Roll',
        description: 'Spicy chicken and cheese roll, contains double egg filling.',
        price: 110,
      ),
      MenuItem(
        name: 'Double Egg Chicken Roll',
        description: 'Chicken and egg stuffed roll. Contains egg.',
        price: 90,
      ),
      MenuItem(
        name: 'Double Egg Roll',
        description: 'Crispy, savory rolls filled with two eggs. Contains egg.',
        price: 70,
      ),
      MenuItem(
        name: 'Egg Cheese Roll',
        description: 'Rolled bread filled with egg and cheese. Contains egg.',
        price: 80,
      ),
      MenuItem(
        name: 'Egg Roll',
        description: 'Crispy, deep-fried roll filled with veggies and meat. Contains egg.',
        price: 60,
      ),
      MenuItem(
        name: 'Paneer Cheese Roll',
        description: 'Indian-spiced cheese filling wrapped in a crispy roll.',
        price: 100,
      ),
      MenuItem(
        name: 'Paneer Roll',
        description: 'Spicy grilled paneer wrapped in a soft Indian bread roll.',
        price: 80,
      ),
      MenuItem(
        name: 'Seekh kebab Cheese Roll',
        description: 'Spiced, grilled kebab and cheese rolled in bread.',
        price: 160,
      ),
      MenuItem(
        name: 'Seekh kebab Roll',
        description: 'Spiced, grilled kebab wrapped in bread, often contains egg.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg Cheese Roll',
        description: 'Cheesy roll filled with mixed vegetables, perfect for snacking.',
        price: 70,
      ),
      MenuItem(
        name: 'Veg Roll',
        description: 'Delicious rolled wrap filled with assorted fresh vegetables.',
        price: 50,
      ),
    ],
  ),
  MenuCategory(
    name: 'Barbeque',
    items: [
      MenuItem(
        name: 'Chicken Malai Kebab (Full)',
        description: 'Tender chicken pieces marinated, cream-coated, and grilled.',
        price: 380,
      ),
      MenuItem(
        name: 'Chicken Malai Kebab (Half)',
        description: 'Creamy, tender half portion of chicken kebab. No egg included.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Platter',
        description: 'Assorted chicken cuts served with sides. May contain egg.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Seekh Kebab (Full)',
        description: 'Grilled, spiced ground chicken skewers, full-sized.',
        price: 330,
      ),
      MenuItem(
        name: 'Chicken Seekh Kebab (Half)',
        description: 'Spiced, grilled minced chicken on skewers. Half portion.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Tandoori (Full)',
        description: 'Spicy, marinated grilled chicken served whole. Indian cuisine.',
        price: 440,
      ),
      MenuItem(
        name: 'Chicken Tandoori (Half)',
        description: 'Spicy, marinated half chicken, grilled in a tandoor oven.',
        price: 220,
      ),
      MenuItem(
        name: 'Chicken Tikka Kebab (Full)',
        description: 'Grilled, marinated chicken skewers, Indian spices. Full portion.',
        price: 330,
      ),
      MenuItem(
        name: 'Chicken Tikka Kebab (Half)',
        description: 'Grilled skewers of marinated chicken pieces, Indian spices. Half portion.',
        price: 170,
      ),
      MenuItem(
        name: 'Paneer Tikka (Full)',
        description: 'Grilled Indian cheese cubes marinated in spices, served with chutney.',
        price: 350,
      ),
      MenuItem(
        name: 'Paneer Tikka (Half)',
        description: 'Spiced, grilled Indian cheese cubes. Vegetarian, half portion.',
        price: 180,
      ),
      MenuItem(
        name: 'Tandoori Tangdi (Full)',
        description: 'Spicy, full chicken legs marinated and cooked in a tandoor.',
        price: 350,
      ),
      MenuItem(
        name: 'Tandoori Tangdi (Half)',
        description: 'Spicy, half chicken leg marinated and grilled in tandoor.',
        price: 180,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese',
    items: [
      MenuItem(
        name: 'Chicken Chowmin (Full)',
        description: 'Stir-fried noodles with chicken, vegetables and spices. Contains egg.',
        price: 140,
      ),
      MenuItem(
        name: 'Chicken Chowmin (Half)',
        description: 'Half portion of stir-fried noodles with chicken. May contain egg.',
        price: 90,
      ),
      MenuItem(
        name: 'Chicken Hakka Noodles',
        description: 'Stir-fried noodles with chicken, vegetables, and Asian spices.',
        price: 150,
      ),
      MenuItem(
        name: 'Egg Chowmin (Full)',
        description: 'Full portion of stir-fried noodles with vegetables, contains egg.',
        price: 120,
      ),
      MenuItem(
        name: 'Egg Chowmin (Half)',
        description: 'Half-portion stir-fried noodles with vegetables, contains egg.',
        price: 80,
      ),
      MenuItem(
        name: 'Non Veg Schezwan Chowmin (Full)',
        description: 'Spicy stir-fried noodles with mixed meat and veggies. Contains egg.',
        price: 160,
      ),
      MenuItem(
        name: 'Non Veg Schezwan Chowmin (Half)',
        description: 'Spicy half-portion noodle dish with meat and Schezwan sauce.',
        price: 100,
      ),
      MenuItem(
        name: 'Veg Chowmin (Full)',
        description: 'Stir-fried noodles with mixed vegetables and oriental spices.',
        price: 110,
      ),
      MenuItem(
        name: 'Veg Chowmin (Half)',
        description: 'Half portion of mixed vegetable stir-fried noodles.',
        price: 70,
      ),
      MenuItem(
        name: 'Veg Hakka Noodles',
        description: 'Stir-fried noodles with mixed vegetables in soy-based sauce.',
        price: 120,
      ),
      MenuItem(
        name: 'Veg Manchurian (Full)',
        description: 'Indo-Chinese dish with fried vegetable balls in spicy sauce.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg Manchurian (Half)',
        description: 'Half serving of mixed vegetable balls in spicy soy sauce.',
        price: 80,
      ),
      MenuItem(
        name: 'Veg Schezwan Chowmin (Full)',
        description: 'Spicy, stir-fried Chinese noodles with mixed vegetables, Schezwan style.',
        price: 120,
      ),
      MenuItem(
        name: 'Veg Schezwan Chowmin (Half)',
        description: 'Spicy stir-fried noodles with vegetables, Schezwan style (half portion).',
        price: 80,
      ),
    ],
  ),
  MenuCategory(
    name: 'Veg Snacks',
    items: [
      MenuItem(
        name: 'American Corn',
        description: 'Sweet, juicy corn kernels cooked with butter and spices.',
        price: 140,
      ),
      MenuItem(
        name: 'Crispy Corn',
        description: 'Fried corn kernels, seasoned and crispy. Vegetarian dish.',
        price: 120,
      ),
      MenuItem(
        name: 'French Fries',
        description: 'Crispy, golden fried potato sticks, vegetarian-friendly.',
        price: 80,
      ),
      MenuItem(
        name: 'Mushroom Chilly (Full)',
        description: 'Spicy, stir-fried mushrooms with hot chillies. Vegetarian dish.',
        price: 170,
      ),
      MenuItem(
        name: 'Mushroom Chilly (Half)',
        description: 'Spicy half-portion mushroom dish with chillies, vegetarian.',
        price: 120,
      ),
      MenuItem(
        name: 'Paneer Chatpata',
        description: 'Spicy Indian dish with paneer, vegetables, and tangy sauces.',
        price: 140,
      ),
      MenuItem(
        name: 'Paneer Chilly (Full)',
        description: 'Spicy Indian dish with fried paneer in chili sauce.',
        price: 170,
      ),
      MenuItem(
        name: 'Paneer Chilly (Half)',
        description: 'Spicy, stir-fried Indian cheese dish, half-portion.',
        price: 120,
      ),
    ],
  ),
  MenuCategory(
    name: 'Non-Veg Snacks',
    items: [
      MenuItem(
        name: 'Chicken Chilli (Full)',
        description: 'Spicy chicken dish with peppers and spices. Contains no egg.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Chilli (Half)',
        description: 'Spicy half chicken sautéed with hot chili peppers.',
        price: 120,
      ),
      MenuItem(
        name: 'Chicken Pakoda (Full)',
        description: 'Deep-fried, spicy Indian chicken fritters. Contains no egg.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Pakoda (Half)',
        description: 'Crispy, spicy half-portion chicken fritters, Indian style.',
        price: 120,
      ),
    ],
  ),
  MenuCategory(
    name: 'Bread',
    items: [
      MenuItem(
        name: 'laccha Paratha',
        description: 'Flaky, multi-layered Indian bread, fried to perfection. Vegetarian.',
        price: 40,
      ),
    ],
  ),
  MenuCategory(
    name: 'Veg Main Course',
    items: [
      MenuItem(
        name: 'Mushroom Masala (Full)',
        description: 'Spicy, rich Indian curry with full-flavored sautéed mushrooms.',
        price: 230,
      ),
      MenuItem(
        name: 'Mushroom Masala (Half)',
        description: 'Spicy half-portion Indian curry with mushrooms, vegetarian.',
        price: 140,
      ),
      MenuItem(
        name: 'Paneer Butter Masala (Full)',
        description: 'Creamy, spicy Indian dish with paneer in buttery tomato sauce.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Butter Masala (Half)',
        description: 'Creamy, spicy tomato sauce with soft paneer cubes (Half portion).',
        price: 150,
      ),
      MenuItem(
        name: 'Paneer Kadhai (Full)',
        description: 'Spicy Indian dish with sautéed paneer cheese and bell peppers.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Kadhai (Half)',
        description: 'Indian dish with sautéed paneer in spicy tomato gravy. Vegetarian.',
        price: 140,
      ),
    ],
  ),
  MenuCategory(
    name: 'Non-Veg Main Course',
    items: [
      MenuItem(
        name: 'Chicken Butter Masala (Full)',
        description: 'Creamy, spicy chicken dish in buttery tomato sauce.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Butter Masala (Half)',
        description: 'Creamy, spiced half-portion chicken dish in buttery tomato sauce.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Hyderabdi (Full)',
        description: 'Spicy, full chicken curry with Hyderabadi spices. Contains no egg.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Hyderabdi (Half)',
        description: 'Spicy half chicken dish from Hyderabad, India.',
        price: 180,
      ),
      MenuItem(
        name: 'Chicken Kassa (Full)',
        description: 'Spicy, slow-cooked, full chicken in a rich Indian gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Kassa (Half)',
        description: 'Spicy, tender half chicken cooked in thick Indian gravy.',
        price: 150,
      ),
      MenuItem(
        name: 'Chicken Latpat (Full)',
        description: 'Full-sized, spicy chicken dish with robust Indian flavors.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Latpat (Half)',
        description: 'Half portion of spicy, flavorful chicken dish. Contains no egg.',
        price: 150,
      ),
      MenuItem(
        name: 'Kadhai Chicken (Full)',
        description: 'Spicy Indian chicken curry cooked in a kadhai. No egg.',
        price: 250,
      ),
      MenuItem(
        name: 'Kadhai Chicken (Half)',
        description: 'Spiced, half portion chicken cooked in traditional Indian kadhai.',
        price: 150,
      ),
      MenuItem(
        name: 'Mughlai Chicken (Full)',
        description: 'Spiced, creamy Indian chicken dish. Full portion. Contains no egg.',
        price: 320,
      ),
      MenuItem(
        name: 'Mughlai Chicken (Half)',
        description: 'Spiced, creamy Indian chicken dish, half portion.',
        price: 200,
      ),
    ],
  ),
];

const List<MenuCategory> renukaMenu = [
  MenuCategory(
    name: 'Dosa',
    items: [
      MenuItem(
        name: 'Akhbari Masala Dosa',
        description: 'Spicy, crispy dosa filled with flavorful potato masala.',
        price: 110,
      ),
      MenuItem(
        name: 'Anarkali Masala Dosa',
        description: 'Delicious South Indian crepe with flavorful potato filling.',
        price: 110,
      ),
      MenuItem(
        name: 'Butter Masala Dosa',
        description: 'Crispy, savory Indian crepe with a spiced potato and butter filling.',
        price: 100,
      ),
      MenuItem(
        name: 'Kashmiri Masala Dosa',
        description: 'Spicy, flavorful dosa with a Kashmiri twist.',
        price: 120,
      ),
      MenuItem(
        name: 'Malai Masala Dosa',
        description: 'Creamy, spicy dosa with potato filling.',
        price: 120,
      ),
      MenuItem(
        name: 'Masala Dosa',
        description: 'Savory, thin crepe filled with spiced potato and served with chutney.',
        price: 90,
      ),
      MenuItem(
        name: 'Onion Butter Masala Dosa',
        description: 'Flavorful dosa with onion, butter, and masala filling.',
        price: 105,
      ),
      MenuItem(
        name: 'Onion Butter Sada Dosa',
        description: 'Savory, crispy dosa with flavorful onion and butter.',
        price: 80,
      ),
      MenuItem(
        name: 'Onion Masala Dosa',
        description: 'Savory crepe with spiced potato filling and onions.',
        price: 100,
      ),
      MenuItem(
        name: 'Rawa Dosa',
        description: 'Crispy, savory South Indian crepe, often made with semolina.',
        price: 110,
      ),
      MenuItem(
        name: 'Renuka Spl. Dosa',
        description: 'A special dosa from Renuka, delicious and savory.',
        price: 160,
      ),
      MenuItem(
        name: 'Tomato Uttapam',
        description: 'Savory pancake made with rice and lentil batter, topped with tomatoes.',
        price: 60,
      ),
      MenuItem(
        name: 'Veg Uttapam',
        description: 'Savory pancake, crisp outside, soft inside, with vegetables.',
        price: 70,
      ),
    ],
  ),
  MenuCategory(
    name: 'Soup',
    items: [
      MenuItem(
        name: 'Chicken Hot & Sour Soup',
        description: 'Spicy, tangy chicken soup with vegetables.',
        price: 120,
      ),
      MenuItem(
        name: 'Chicken Lemon Coriender Soup',
        description: 'Flavorful chicken soup with a zesty lemon and coriander kick.',
        price: 120,
      ),
      MenuItem(
        name: 'Chicken Manchow Soup',
        description: 'Spicy, flavorful chicken soup with vegetables.',
        price: 110,
      ),
      MenuItem(
        name: 'Chicken Sweet Corn Soup',
        description: 'Savory chicken and sweet corn in a comforting soup.',
        price: 120,
      ),
      MenuItem(
        name: 'Cream Of Tomato Soup',
        description: 'Creamy, rich tomato soup, a comforting classic.',
        price: 80,
      ),
      MenuItem(
        name: 'Prawn Manchow Soup',
        description: 'Spicy, savory soup with prawns, vegetables, and a hint of garlic.',
        price: 120,
      ),
      MenuItem(
        name: 'Veg Hot & Sour Soup',
        description: 'Spicy, tangy, vegetable-filled soup.',
        price: 100,
      ),
      MenuItem(
        name: 'Veg Lemon Coriender Soup',
        description: 'Vegetable lemon coriander soup.',
        price: 100,
      ),
      MenuItem(
        name: 'Veg Manchow Soup',
        description: 'Spicy, savory vegetable soup with a hint of ginger and garlic.',
        price: 90,
      ),
      MenuItem(
        name: 'Veg Sweet Corn Soup',
        description: 'Savory, creamy, and sweet corn soup with fresh vegetables.',
        price: 100,
      ),
    ],
  ),
  MenuCategory(
    name: 'Salad',
    items: [
      MenuItem(
        name: 'Boondi Raita',
        description: 'A cooling yogurt side dish with crispy chickpea pearls.',
        price: 110,
      ),
      MenuItem(
        name: 'Green Salad',
        description: 'Fresh mixed greens with a light, refreshing dressing.',
        price: 80,
      ),
      MenuItem(
        name: 'Mix Raita',
        description: 'Cool, creamy yogurt with mixed vegetables and spices.',
        price: 110,
      ),
      MenuItem(
        name: 'Onion Salad',
        description: 'Fresh, crisp onion salad, a refreshing accompaniment to any meal.',
        price: 40,
      ),
      MenuItem(
        name: 'Pineapple Raita',
        description: 'Sweet and tangy pineapple yogurt dish.',
        price: 110,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Veg)',
    items: [
      MenuItem(
        name: 'American Corn (Boiled)',
        description: 'Boiled American corn, tender and sweet.',
        price: 180,
      ),
      MenuItem(
        name: 'Baby Corn Chilli',
        description: 'Crispy baby corn stir-fried with vibrant peppers and spicy sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Baby Corn Manchurian',
        description: 'Crispy fried baby corn tossed in a spicy, tangy Manchurian sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Cheese Ball (10 Pc)',
        description: 'Savory cheese balls, 10 pieces, perfect as a vegetarian starter.',
        price: 280,
      ),
      MenuItem(
        name: 'Crispy American Corn',
        description: 'Crispy, sweet corn kernels, a delightful vegetarian starter.',
        price: 210,
      ),
      MenuItem(
        name: 'Duplex Mushroom',
        description: 'Earthy, savory mushrooms, a delicious vegetarian starter.',
        price: 300,
      ),
      MenuItem(
        name: 'French Fries',
        description: 'Crispy, golden potato sticks, perfectly salted.',
        price: 120,
      ),
      MenuItem(
        name: 'Mushroom Chilly',
        description: 'Spicy, savory, and flavorful mushroom dish, perfect as a vegetarian starter.',
        price: 250,
      ),
      MenuItem(
        name: 'Mushroom Salt & papper',
        description: 'Savory mushrooms with a delightful kick of salt and pepper.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer 65',
        description: 'Spicy, crispy fried paneer appetizer, bursting with flavor.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Ball',
        description: 'Delicious vegetarian starter, paneer and spices, fried to perfection.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Chatpata',
        description: 'Spicy, tangy paneer starter with vegetables.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Chilli Dry',
        description: 'Spicy, crispy paneer appetizer with a kick.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Finger (6 Pc)',
        description: 'Six pieces of fried paneer.',
        price: 200,
      ),
      MenuItem(
        name: 'Paneer Majestic',
        description: 'Spicy paneer appetizer, rich and flavorful.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Manchurian',
        description: 'Spicy, Indo-Chinese paneer dish, popular vegetarian appetizer.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Pakoda (6 Pcs)',
        description: 'Crispy paneer fritters, 6 pieces, vegetarian starter.',
        price: 180,
      ),
      MenuItem(
        name: 'Renuka Special Cutlet',
        description: 'Delicious vegetarian cutlet, a Renuka special.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg Cheese Corn patties',
        description: 'Delicious vegetarian patties with cheese and corn.',
        price: 260,
      ),
      MenuItem(
        name: 'Veg Crispy',
        description: 'Crispy vegetarian dish, a popular starter.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Cutlet (4 Pcs)',
        description: 'Delicious vegetarian cutlets, 4 pieces.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg Manchurian',
        description: 'Delicious Indo-Chinese vegetarian dish with savory, spiced vegetable balls.',
        price: 160,
      ),
      MenuItem(
        name: 'Veg Pakoda (6 Pc)',
        description: 'Crispy fried vegetable fritters, 6 pieces.',
        price: 150,
      ),
      MenuItem(
        name: 'Vegetable Lollipop',
        description: 'Crispy vegetable balls on a stick, deep-fried to golden perfection.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Non-Veg)',
    items: [
      MenuItem(
        name: 'Bali Chicken (6 Pcs)',
        description: 'Spicy chicken starter, six pieces.',
        price: 350,
      ),
      MenuItem(
        name: 'Bali Prawn (6 Pcs)',
        description: 'Grilled prawns with Balinese spices, served in a set of six.',
        price: 400,
      ),
      MenuItem(
        name: 'Chicken Cutlet (2 pc)',
        description: 'Two pieces of chicken cutlet.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Ghee Fry',
        description: 'Savory chicken cooked in ghee, a flavorful non-vegetarian starter.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Manchurian',
        description: 'Spicy, fried chicken with a rich, savory, and slightly sweet sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Pakoda',
        description: 'Crispy fried chicken fritters, a popular Indian appetizer.',
        price: 190,
      ),
      MenuItem(
        name: 'Chicken Pakoda (B.L)',
        description: 'Chicken Pakoda is a boneless, fried, savory Indian appetizer.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Salt & Pepper',
        description: 'Savory chicken with a peppery kick, a delightful non-vegetarian starter.',
        price: 260,
      ),
      MenuItem(
        name: 'Chilli Chicken (B.L)',
        description: 'Spicy boneless chicken, a popular non-vegetarian starter.',
        price: 270,
      ),
      MenuItem(
        name: 'Chilly Chicken dry',
        description: 'Spicy, dry chicken appetizer.',
        price: 260,
      ),
      MenuItem(
        name: 'Crunchy Chicken',
        description: 'Crispy, flavorful chicken, perfect for a non-vegetarian starter.',
        price: 290,
      ),
      MenuItem(
        name: 'Drums of Heaven (Full)',
        description: 'Spicy, crispy chicken drumsticks, a popular Indo-Chinese appetizer.',
        price: 490,
      ),
      MenuItem(
        name: 'Drums of Heaven (Half)',
        description: 'Savory non-vegetarian starter, half portion, delicious chicken drumsticks.',
        price: 260,
      ),
      MenuItem(
        name: 'Fish Finger',
        description: 'Crispy fried fish appetizer, perfect for dipping.',
        price: 250,
      ),
      MenuItem(
        name: 'Prawn Chilli Dry (8 Pcs)',
        description: 'Spicy dry prawn starter with 8 pieces.',
        price: 320,
      ),
      MenuItem(
        name: 'Prawn Pakoda (8 Pcs)',
        description: 'Crispy fried prawns, Indian spiced fritters (8 pieces).',
        price: 270,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoor',
    items: [
      MenuItem(
        name: 'Chicken boti kaba (Full)',
        description: 'Full portion of marinated chicken boti kebab.',
        price: 450,
      ),
      MenuItem(
        name: 'Chicken boti Kabab (Half)',
        description: 'Tender chicken marinated and grilled to perfection.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Haryali Tikaa (8 Pcs)',
        description: 'Succulent green-marinated chicken pieces cooked in a tandoor.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Leg Kabab (1 Pc)',
        description: 'Tender chicken leg, expertly grilled in a tandoor.',
        price: 160,
      ),
      MenuItem(
        name: 'Chicken pahadi kabab (8 pcs)',
        description: 'Chicken pahadi kabab: 8 succulent pieces from the Tandoor.',
        price: 350,
      ),
      MenuItem(
        name: 'Chicken Reshmi Kabab (8 Pcs)',
        description: 'Tender, marinated chicken pieces, grilled to perfection.',
        price: 380,
      ),
      MenuItem(
        name: 'Chicken Seekh Kabab',
        description: 'Minced chicken, spiced, molded on skewers, and grilled in a tandoor.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Tikka (8 Pcs)',
        description: 'Delicious grilled chicken pieces, flavorful and tender.',
        price: 350,
      ),
      MenuItem(
        name: 'Fish Ajwaini Tikka (6 Pcs)',
        description: 'Tandoor-cooked fish marinated with ajwain, served as 6 pieces.',
        price: 260,
      ),
      MenuItem(
        name: 'Fish Tikka (6 Pcs)',
        description: 'Six pieces of grilled fish, marinated in spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Malai Murg Tikka (8 Pcs)',
        description: 'Tender chicken marinated in cream, cheese, and spices, cooked in a tandoor.',
        price: 380,
      ),
      MenuItem(
        name: 'Murg Kalimirch (8 Pcs)',
        description: 'Grilled chicken with black pepper, a flavorful Indian dish.',
        price: 370,
      ),
      MenuItem(
        name: 'Paneer Tikka (8 Pcs)',
        description: 'Grilled paneer, marinated in spices, served as 8 delicious pieces.',
        price: 320,
      ),
      MenuItem(
        name: 'Sahi Paneer Tika (8 Pcs)',
        description: 'Delicious grilled paneer tikka, 8 pieces.',
        price: 330,
      ),
      MenuItem(
        name: 'Stuffed Mushroom (10 pcs)',
        description: 'Delicious stuffed mushrooms, perfect as an appetizer.',
        price: 280,
      ),
      MenuItem(
        name: 'Tandoori Aloo (10 Pcs)',
        description: 'Baked potatoes with tandoori spices, 10 pieces.',
        price: 150,
      ),
      MenuItem(
        name: 'Tandoori Chicken (Full)',
        description: 'Whole chicken marinated and cooked in a clay oven.',
        price: 450,
      ),
      MenuItem(
        name: 'Tandoori Chicken (Half)',
        description: 'Marinated chicken, slow-cooked in a traditional clay oven.',
        price: 250,
      ),
      MenuItem(
        name: 'Tandoori Gobhi (10 pcs)',
        description: 'Marinated cauliflower roasted in a traditional tandoor oven.',
        price: 150,
      ),
      MenuItem(
        name: 'Tangdi Kabab (2 Pcs)',
        description: 'Flavorful chicken drumsticks, marinated and cooked in a tandoor.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese (Rice & Noodles)',
    items: [
      MenuItem(
        name: 'Chicken Fried Rice',
        description: 'Classic Chinese stir-fried rice with chicken and vegetables.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Noodles (Gravy)',
        description: 'Savory chicken noodles with rich, flavorful gravy.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Schezwan Noodles',
        description: 'Spicy, flavorful noodles with chicken, a Chinese culinary delight.',
        price: 220,
      ),
      MenuItem(
        name: 'Egg Chicken Fried Rice',
        description: 'Savory fried rice with egg and chicken.',
        price: 220,
      ),
      MenuItem(
        name: 'Egg Chicken Noodles',
        description: 'Savory egg chicken noodles, a popular Chinese dish.',
        price: 190,
      ),
      MenuItem(
        name: 'Egg Chicken Schezwan Fried Rice',
        description: 'Spicy, flavorful fried rice with egg and chicken.',
        price: 220,
      ),
      MenuItem(
        name: 'Egg Fried Rice',
        description: 'Delicious stir-fried rice with eggs, vegetables, and savory seasonings.',
        price: 190,
      ),
      MenuItem(
        name: 'Egg Hakka Noodles',
        description: 'Flavorful stir-fried noodles with egg and vegetables.',
        price: 170,
      ),
      MenuItem(
        name: 'Egg Schezwan Fried Rice',
        description: 'Spicy fried rice with egg, a Chinese classic.',
        price: 190,
      ),
      MenuItem(
        name: 'Egg Schezwan Noodles',
        description: 'Spicy noodles with scrambled egg, Indo-Chinese style.',
        price: 190,
      ),
      MenuItem(
        name: 'Mix Schezwan Noodles (Non-Veg)',
        description: 'Spicy non-vegetarian noodles with Schezwan flavor.',
        price: 250,
      ),
      MenuItem(
        name: 'Mix Schezwan Noodles (Veg)',
        description: 'Flavorful Schezwan noodles with mixed vegetables.',
        price: 210,
      ),
      MenuItem(
        name: 'Mixed Noodles (Non-veg)',
        description: 'Flavorful non-vegetarian mixed noodles.',
        price: 230,
      ),
      MenuItem(
        name: 'Mixed Noodles (Veg)',
        description: 'Delicious mixed vegetable noodles, a Chinese classic.',
        price: 200,
      ),
      MenuItem(
        name: 'Mixed Schezwan fried rice (Non-Veg)',
        description: 'Savory Schezwan fried rice with mixed non-vegetarian ingredients.',
        price: 260,
      ),
      MenuItem(
        name: 'Prawn Fried Rice',
        description: 'Flavorful fried rice with succulent prawns.',
        price: 250,
      ),
      MenuItem(
        name: 'Special veg schezwan fried rice',
        description: 'A special vegetable Schezwan fried rice.',
        price: 210,
      ),
      MenuItem(
        name: 'Veg Fried Rice',
        description: 'Flavorful rice with mixed vegetables, a popular Chinese dish.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Hakka Noodles',
        description: 'Delicious stir-fried noodles with fresh vegetables.',
        price: 160,
      ),
      MenuItem(
        name: 'Veg Noodles (Gravy)',
        description: 'Flavorful vegetarian noodles with a savory gravy.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Schezwan Fried Rice',
        description: 'Spicy, flavorful fried rice with vegetables, a Chinese classic.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Schezwan Noodles',
        description: 'Spicy, flavorful noodles with vegetables.',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese Main Course',
    items: [
      MenuItem(
        name: 'Chicken Hot Garlic',
        description: 'Spicy chicken with garlic, a popular Chinese main course.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Manchurian Gravy',
        description: 'Spicy, tangy chicken with gravy, a popular Indo-Chinese dish.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Sweet and Sour',
        description: 'Sweet and sour chicken: a classic Chinese main course.',
        price: 290,
      ),
      MenuItem(
        name: 'Chilly Chicken Gravy',
        description: 'Spicy, flavorful chicken in gravy, a popular Indo-Chinese main course.',
        price: 270,
      ),
      MenuItem(
        name: 'Dragon Chicken',
        description: 'Spicy, flavorful chicken dish, perfect for an Asian-inspired meal.',
        price: 300,
      ),
      MenuItem(
        name: 'Garlic Chicken Boneless',
        description: 'Tender chicken with garlic, a delicious Chinese main course.',
        price: 290,
      ),
      MenuItem(
        name: 'Prawn Chilly Gravy',
        description: 'Spicy, flavorful prawns in rich, aromatic gravy.',
        price: 330,
      ),
      MenuItem(
        name: 'Prawn Hot Garlic',
        description: 'Spicy Prawn Hot Garlic: a delicious Chinese main course.',
        price: 340,
      ),
      MenuItem(
        name: 'Prawn Sweet and Sour',
        description: 'Sweet and sour prawns, a Chinese main course.',
        price: 340,
      ),
    ],
  ),
  MenuCategory(
    name: 'Indian Veg Main Course',
    items: [
      MenuItem(
        name: 'Aloo gobi masala',
        description: 'Flavorful Indian potato and cauliflower curry, spiced to perfection.',
        price: 160,
      ),
      MenuItem(
        name: 'Aloo potol rasa',
        description: 'Potato and pointed gourd curry, a delicious Indian vegetarian dish.',
        price: 140,
      ),
      MenuItem(
        name: 'Baby Corn masala',
        description: 'Spicy baby corn in a rich, flavorful Indian curry.',
        price: 190,
      ),
      MenuItem(
        name: 'Chana Masala',
        description: 'Spicy, tangy chickpea curry, popular Indian vegetarian main course.',
        price: 170,
      ),
      MenuItem(
        name: 'Malai Kofta',
        description: 'Creamy, rich Indian dumpling curry, often served with naan or rice.',
        price: 220,
      ),
      MenuItem(
        name: 'Methi matar malai',
        description: 'Creamy fenugreek and peas curry.',
        price: 280,
      ),
      MenuItem(
        name: 'Mix veg',
        description: 'A colorful medley of seasonal vegetables in a flavorful gravy.',
        price: 200,
      ),
      MenuItem(
        name: 'Mushroom peas masala',
        description: 'A savory Indian curry with mushrooms and peas.',
        price: 260,
      ),
      MenuItem(
        name: 'Navaratna',
        description: 'Navaratna is a rich, creamy, and flavorful mixed vegetable curry.',
        price: 300,
      ),
      MenuItem(
        name: 'Palak Paneer',
        description: 'Spinach and Indian cheese curry.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Bharta',
        description: 'Creamy mashed paneer with Indian spices, a delicious vegetarian delight.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Butter masala',
        description: 'Rich, creamy, tomato-based Indian paneer curry.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Dopyaza',
        description: 'Rich, creamy Indian cottage cheese curry with double the onions.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Finger masala (6 pc)',
        description: 'Six pieces of flavorful paneer in a rich masala sauce.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Hyderabadi',
        description: 'Creamy paneer curry, rich and spicy, from Hyderabad.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Kadhai',
        description: 'Cottage cheese cooked in a spicy, flavorful tomato-based gravy.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer kaju curry',
        description: 'Creamy paneer and cashews in a rich, flavorful curry.',
        price: 310,
      ),
      MenuItem(
        name: 'Paneer lababdar',
        description: 'Rich, creamy Indian paneer curry with vibrant flavors.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer munia',
        description: 'Creamy Indian cottage cheese curry, a delightful vegetarian main course.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Pasanda',
        description: 'Creamy paneer dish with rich gravy, a North Indian delight.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Patiala',
        description: 'Creamy paneer in a rich, spicy gravy.',
        price: 310,
      ),
      MenuItem(
        name: 'Paneer Punjabi',
        description: 'Flavorful Indian vegetarian main course with paneer, Punjabi style.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer sahi korma',
        description: 'Rich, creamy Indian vegetarian curry with paneer.',
        price: 300,
      ),
      MenuItem(
        name: 'Paneer Salimar',
        description: 'Creamy paneer in a rich, aromatic Indian vegetable curry.',
        price: 300,
      ),
      MenuItem(
        name: 'Paneer tikka masala (8 pc)',
        description: 'Grilled paneer in a creamy, spiced tomato gravy.',
        price: 290,
      ),
      MenuItem(
        name: 'Renuka Special Veg',
        description: 'Flavorful Indian vegetarian dish, a chef\'s special creation.',
        price: 350,
      ),
      MenuItem(
        name: 'Seasonal veg curry',
        description: 'A delightful and flavorful Indian vegetable curry.',
        price: 150,
      ),
      MenuItem(
        name: 'Veg Butter Masala',
        description: 'Rich, creamy, and flavorful vegetable curry, a North Indian delight.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg diwani handi',
        description: 'Mixed vegetables cooked in a rich, creamy, and flavorful gravy.',
        price: 310,
      ),
      MenuItem(
        name: 'Veg Hyderabadi',
        description: 'Flavorful Indian vegetarian dish with rich, aromatic gravy and vegetables.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg Jalfriezee',
        description: 'Mixed vegetables stir-fried in a spicy tomato-based sauce.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg Jaypuri',
        description: 'Flavorful Indian vegetarian dish with mixed vegetables and rich gravy.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg Kadhai',
        description: 'Mixed vegetables in a spicy tomato-based gravy.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg kofta',
        description: 'Delicious vegetable dumplings in a rich, flavorful gravy.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Kolapuri',
        description: 'Spicy mixed vegetable curry, a vibrant Indian main course.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg Kundan Masala',
        description: 'Rich, flavorful Indian vegetarian curry with mixed vegetables.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg Maharaja',
        description: 'Rich, flavorful Indian vegetarian dish fit for royalty.',
        price: 200,
      ),
    ],
  ),
  MenuCategory(
    name: 'Inidan Non-Veg Main Course',
    items: [
      MenuItem(
        name: 'Chicken Afgani',
        description: 'Creamy, rich, and flavorful chicken dish.',
        price: 400,
      ),
      MenuItem(
        name: 'Chicken Amritswary',
        description: 'Spicy Indian non-vegetarian chicken dish, a main course.',
        price: 310,
      ),
      MenuItem(
        name: 'Chicken Besara',
        description: 'Savory Indian chicken curry with mustard and spices.',
        price: 380,
      ),
      MenuItem(
        name: 'Chicken Butter Masala',
        description: 'Rich, creamy, and flavorful Indian chicken curry.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Curry',
        description: 'A savory Indian non-vegetarian main course.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Dopyaza',
        description: 'Flavorful chicken cooked with onions, a classic Indian non-vegetarian delight.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Hariyali',
        description: 'Tender chicken in a vibrant, flavorful green herb marinade.',
        price: 400,
      ),
      MenuItem(
        name: 'Chicken Hyderabadi',
        description: 'Flavorful, aromatic chicken curry from Hyderabad, rich in spices and history.',
        price: 440,
      ),
      MenuItem(
        name: 'Chicken Indian Chilli',
        description: 'Spicy, flavorful chicken dish with Indian-Chinese influences.',
        price: 350,
      ),
      MenuItem(
        name: 'Chicken Kadhai',
        description: 'Spicy chicken cooked in a wok with bell peppers and onions.',
        price: 430,
      ),
      MenuItem(
        name: 'Chicken Kassa',
        description: 'Spicy Indian non-vegetarian chicken dish.',
        price: 180,
      ),
      MenuItem(
        name: 'Chicken Kolapuri',
        description: 'Spicy, aromatic chicken curry from Kolhapur, India.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken lababdar',
        description: 'Rich, creamy, and flavorful Indian chicken curry.',
        price: 400,
      ),
      MenuItem(
        name: 'Chicken Latpat',
        description: 'Spicy Indian chicken dish, a rich non-vegetarian main course.',
        price: 190,
      ),
      MenuItem(
        name: 'Chicken Masala',
        description: 'Rich, flavorful Indian chicken dish with aromatic spices.',
        price: 180,
      ),
      MenuItem(
        name: 'Chicken Moghlai',
        description: 'Rich, creamy chicken curry, a Mughlai delicacy.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Rana Masala',
        description: 'Spicy chicken curry, rich and flavorful, perfect with naan.',
        price: 270,
      ),
      MenuItem(
        name: 'Chicken Salimar',
        description: 'Rich, creamy chicken curry with nuts and aromatic spices.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken Tikka Masala',
        description: 'Creamy, spiced chicken in a rich tomato sauce.',
        price: 450,
      ),
      MenuItem(
        name: 'Leg Kassa (Single Leg)',
        description: 'Spicy Indian non-vegetarian main course with a single leg piece.',
        price: 200,
      ),
      MenuItem(
        name: 'Murg Malai Masala',
        description: 'Creamy chicken curry with rich, aromatic spices.',
        price: 410,
      ),
      MenuItem(
        name: 'Murg methi malai',
        description: 'Creamy chicken with fenugreek leaves.',
        price: 380,
      ),
      MenuItem(
        name: 'Murg Musallam',
        description: 'Whole chicken cooked in a rich, aromatic, and spicy gravy.',
        price: 540,
      ),
      MenuItem(
        name: 'Murg Punjabi',
        description: 'Rich, spicy Indian chicken curry.',
        price: 510,
      ),
    ],
  ),
  MenuCategory(
    name: 'Mutton',
    items: [
      MenuItem(
        name: 'Mati Handi mutton (10 Pcs)',
        description: 'Mati Handi mutton, 10 pieces, slow-cooked to perfection.',
        price: 540,
      ),
      MenuItem(
        name: 'Mati Handi Mutton (6 Pcs)',
        description: 'Flavorful mutton slow-cooked in an earthen pot.',
        price: 360,
      ),
      MenuItem(
        name: 'Mutton do pyaza (5 pcs)',
        description: 'Tender mutton pieces cooked with onions.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Keema masala',
        description: 'Spicy minced mutton curry.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Masala',
        description: 'Spicy, tender mutton in a rich, aromatic gravy.',
        price: 360,
      ),
      MenuItem(
        name: 'Mutton rogan josh',
        description: 'Aromatic, tender lamb in a rich, spicy Kashmiri gravy.',
        price: 360,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rice & Biryani',
    items: [
      MenuItem(
        name: 'Chicken dum Biryani',
        description: 'Flavorful, aromatic rice dish with tender chicken, rich spices.',
        price: 205,
      ),
      MenuItem(
        name: 'Curd Rice',
        description: 'Simple, cooling, and comforting South Indian yogurt rice.',
        price: 95,
      ),
      MenuItem(
        name: 'Dal Khichdi',
        description: 'Comforting lentil and rice dish, often spiced.',
        price: 90,
      ),
      MenuItem(
        name: 'Egg dum Biryani',
        description: 'Fragrant basmati rice, tender egg, and aromatic spices.',
        price: 170,
      ),
      MenuItem(
        name: 'Fish dum Biryani',
        description: 'Fragrant rice and fish, slow-cooked to perfection.',
        price: 240,
      ),
      MenuItem(
        name: 'Jeera Rice',
        description: 'Fragrant basmati rice infused with cumin seeds, a classic Indian side.',
        price: 70,
      ),
      MenuItem(
        name: 'Kashmiri Pulao',
        description: 'Aromatic rice dish with nuts, fruits, and mild spices.',
        price: 180,
      ),
      MenuItem(
        name: 'Lemon Rice',
        description: 'Tangy, flavorful rice dish with a hint of lemon.',
        price: 70,
      ),
      MenuItem(
        name: 'Mutton dum Biryani',
        description: 'Flavorful slow-cooked mutton and rice, a fragrant and hearty dish.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Pulao',
        description: 'Paneer Pulao: A fragrant and flavorful rice dish with soft paneer.',
        price: 140,
      ),
      MenuItem(
        name: 'Peas Pulao',
        description: 'Fragrant rice dish with peas and mild spices.',
        price: 120,
      ),
      MenuItem(
        name: 'Prawn dum Biryani',
        description: 'Flavorful Prawn dum Biryani: Aromatic and delicious.',
        price: 290,
      ),
      MenuItem(
        name: 'Renuka spl. Pulao',
        description: 'Aromatic basmati rice dish, subtly spiced, with tender vegetables and herbs.',
        price: 200,
      ),
      MenuItem(
        name: 'Steam Rice',
        description: 'Fluffy, plain, and perfectly cooked white rice.',
        price: 50,
      ),
      MenuItem(
        name: 'Veg dum Biryani',
        description: 'Aromatic, flavorful, and slow-cooked vegetarian biryani.',
        price: 155,
      ),
      MenuItem(
        name: 'Veg Pulao',
        description: 'Flavorful rice with mixed vegetables and aromatic spices.',
        price: 155,
      ),
    ],
  ),
  MenuCategory(
    name: 'Bread Basket',
    items: [
      MenuItem(
        name: 'Aloo Paratha',
        description: 'Aloo Paratha: Indian flatbread stuffed with spiced mashed potatoes.',
        price: 70,
      ),
      MenuItem(
        name: 'Assorted Bread Basket',
        description: 'Variety of fresh breads, perfect for sharing.',
        price: 200,
      ),
      MenuItem(
        name: 'Butter Naan',
        description: 'Soft, fluffy, oven-baked bread with a rich buttery flavor.',
        price: 50,
      ),
      MenuItem(
        name: 'Butter Tandoor Roti',
        description: 'Fluffy, buttery bread cooked in a tandoor oven.',
        price: 30,
      ),
      MenuItem(
        name: 'Butter Tawa roti',
        description: 'Soft Indian bread, lightly buttered, cooked on a griddle.',
        price: 20,
      ),
      MenuItem(
        name: 'Garlic Naan',
        description: 'Soft, leavened Indian bread with garlic and herbs.',
        price: 75,
      ),
      MenuItem(
        name: 'Gobi Paratha',
        description: 'Cauliflower-stuffed flatbread, a delicious and wholesome Indian delicacy.',
        price: 70,
      ),
      MenuItem(
        name: 'Lachha Paratha',
        description: 'Flaky, layered Indian flatbread, perfect with curries.',
        price: 60,
      ),
      MenuItem(
        name: 'Masala Kulcha',
        description: 'Flavorful Indian bread, spiced and fluffy.',
        price: 85,
      ),
      MenuItem(
        name: 'Onion Kulcha',
        description: 'Soft Indian bread, flavored with onions.',
        price: 70,
      ),
      MenuItem(
        name: 'Plain Naan',
        description: 'Soft, leavened flatbread, perfect for scooping up curries.',
        price: 40,
      ),
      MenuItem(
        name: 'Renuka Spl. Naan',
        description: 'Special Indian flatbread, soft and flavorful.',
        price: 90,
      ),
      MenuItem(
        name: 'Roomali Roti',
        description: 'Thin, soft, and handkerchief-like Indian bread, traditionally cooked on an inverted tawa.',
        price: 50,
      ),
      MenuItem(
        name: 'Tandoor Roti',
        description: 'Indian flatbread baked in a tandoor oven.',
        price: 20,
      ),
      MenuItem(
        name: 'Tandoori Paratha',
        description: 'Flaky Indian bread, cooked in a tandoor.',
        price: 60,
      ),
      MenuItem(
        name: 'Tawa Roti',
        description: 'Indian flatbread, cooked on a griddle.',
        price: 15,
      ),
    ],
  ),
  MenuCategory(
    name: 'Odia Desi Tadka',
    items: [
      MenuItem(
        name: 'Chuna Macho Besar',
        description: 'A traditional Odia fish curry with mustard paste.',
        price: 250,
      ),
      MenuItem(
        name: 'Crab Masala (Per Pc)',
        description: 'Something went wrong. Try again.',
        price: 200,
      ),
      MenuItem(
        name: 'Desi Chicken Kossa (6 pcs)',
        description: 'Spicy Desi Chicken Kossa with 6 pieces.',
        price: 280,
      ),
      MenuItem(
        name: 'Desi Chicken Kossa (Gotta)',
        description: 'Spicy, flavorful chicken curry, a traditional Odia dish.',
        price: 700,
      ),
      MenuItem(
        name: 'Macho Besar (2 pc)',
        description: 'A savory Odiya dish, typically a fish head curry.',
        price: 210,
      ),
      MenuItem(
        name: 'Mati. Handi Mutton (10 pc)',
        description: 'Slow-cooked mutton in an earthen pot, spiced to perfection.',
        price: 540,
      ),
      MenuItem(
        name: 'Pohala Besara (per pc)',
        description: 'Traditional Odia dish, spiced fish/vegetable paste.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dal (Veg- Nonveg)',
    items: [
      MenuItem(
        name: 'DAL BUTTER CREAM',
        description: 'Creamy, rich lentil dish with butter.',
        price: 170,
      ),
      MenuItem(
        name: 'DAL MAHARANI',
        description: 'Creamy, rich lentil dish, a true delicacy.',
        price: 210,
      ),
      MenuItem(
        name: 'DAL MAKHANI',
        description: 'Creamy, rich, and flavorful black lentil curry.',
        price: 180,
      ),
      MenuItem(
        name: 'EGG DAL TADKA (YELLOW)',
        description: 'Savory yellow lentil curry with egg.',
        price: 180,
      ),
      MenuItem(
        name: 'EGG TADKA MIX (NONVEG)',
        description: 'Non-vegetarian egg tadka mix.',
        price: 200,
      ),
      MenuItem(
        name: 'MIX DAL TADKA',
        description: 'Mixed lentils tempered with spices.',
        price: 170,
      ),
      MenuItem(
        name: 'YELLOW DAL FRY',
        description: 'Delicious yellow lentils, tempered with spices, perfect for a hearty meal.',
        price: 100,
      ),
      MenuItem(
        name: 'YELLOW DAL TADKA',
        description: 'Flavorful yellow lentil curry, a vegetarian delight.',
        price: 120,
      ),
    ],
  ),
  MenuCategory(
    name: 'Egg',
    items: [
      MenuItem(
        name: 'Boiled Egg',
        description: 'A simple, nutritious, and versatile protein source.',
        price: 60,
      ),
      MenuItem(
        name: 'Egg Bhujia',
        description: 'Spicy scrambled eggs, a popular Indian street food.',
        price: 100,
      ),
      MenuItem(
        name: 'Egg Bhujia Curry',
        description: 'Spicy Indian scrambled egg curry.',
        price: 110,
      ),
      MenuItem(
        name: 'Egg Curry',
        description: 'Spicy, rich, and flavorful egg dish.',
        price: 115,
      ),
      MenuItem(
        name: 'Egg Masala',
        description: 'Spicy Indian curry with boiled eggs, onions, tomatoes, and aromatic spices.',
        price: 120,
      ),
      MenuItem(
        name: 'Egg Omlet',
        description: 'Fluffy egg omlet, simple and delicious.',
        price: 100,
      ),
      MenuItem(
        name: 'Egg Poach',
        description: 'Poached egg, tender and flavorful.',
        price: 80,
      ),
    ],
  ),
  MenuCategory(
    name: 'Sea Food',
    items: [
      MenuItem(
        name: 'Crab Masala (1 pc)',
        description: 'Spicy crab curry, a flavorful seafood delight.',
        price: 200,
      ),
      MenuItem(
        name: 'Fish Bengali curry (2 pc)',
        description: 'Flavorful Bengali fish curry with two pieces.',
        price: 150,
      ),
      MenuItem(
        name: 'Fish Corainder - masala (2 pc)',
        description: 'Two pieces of fish in coriander masala.',
        price: 150,
      ),
      MenuItem(
        name: 'Fish Fry (2 Pcs)',
        description: 'Two pieces of crispy, fried fish.',
        price: 140,
      ),
      MenuItem(
        name: 'Fish Kalia (2 pc)',
        description: 'Spicy fish curry, a delicious seafood delicacy.',
        price: 160,
      ),
      MenuItem(
        name: 'Fish Masala (2 pc)',
        description: 'Spicy fish curry with two pieces.',
        price: 150,
      ),
      MenuItem(
        name: 'Pamplate Tawa Fry',
        description: 'Delicious pan-fried seafood, rich in flavor.',
        price: 650,
      ),
      MenuItem(
        name: 'Pohla Chatpata (1 pc)',
        description: 'Spicy, flavorful seafood.',
        price: 200,
      ),
      MenuItem(
        name: 'Prawn Butter Masala',
        description: 'Delicious prawn butter masala: A rich, flavorful seafood delight.',
        price: 290,
      ),
      MenuItem(
        name: 'Prawn Malai Curry',
        description: 'Creamy, flavorful prawn curry with coconut milk, a Bengali delicacy.',
        price: 300,
      ),
      MenuItem(
        name: 'Prawn Masala',
        description: 'Spicy prawn curry, a flavorful seafood delight.',
        price: 280,
      ),
    ],
  ),
];

const List<MenuCategory> paapiPetMenu = [
  MenuCategory(
    name: 'Chinese Non-Veg Starter',
    items: [
      MenuItem(
        name: 'Chicken 65',
        description: 'Spicy South Indian fried chicken bites.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Lollipop',
        description: 'Fried chicken drumettes with a flavorful sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Manchurian',
        description: 'Spicy, tangy Indo-Chinese fried chicken in savory sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Olympiya',
        description: 'Creamy chicken casserole with vegetables and cheese topping.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Pakoda',
        description: 'Crispy fried chicken bites with flavorful Indian spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Chilli Chicken Boneless',
        description: 'Spicy boneless chicken with peppers and onions.',
        price: 230,
      ),
      MenuItem(
        name: 'Crispy Chicken',
        description: 'Crispy fried chicken with a golden, crunchy coating.',
        price: 260,
      ),
      MenuItem(
        name: 'Dragon Chicken',
        description: 'Spicy Chinese stir-fried chicken with vegetables and seasonings.',
        price: 260,
      ),
      MenuItem(
        name: 'Fried Chicken',
        description: 'Crispy, juicy fried chicken with savory seasonings.',
        price: 240,
      ),
      MenuItem(
        name: 'Golden Fried Prawn',
        description: 'Crispy prawns in a golden fried coating.',
        price: 350,
      ),
      MenuItem(
        name: 'Lemon Chicken',
        description: 'Tangy citrus chicken with lemony sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Pepper Chicken',
        description: 'Spicy chicken stir-fry with black pepper seasoning.',
        price: 250,
      ),
      MenuItem(
        name: 'Prawn Chilli',
        description: 'Spicy prawns stir-fried with chili peppers.',
        price: 350,
      ),
      MenuItem(
        name: 'Prawn Salt & Pepper',
        description: 'Crispy prawns seasoned with salt and pepper.',
        price: 350,
      ),
      MenuItem(
        name: 'Roasted Chilli Chicken Boneless',
        description: 'Spicy roasted boneless chicken with a kick.',
        price: 250,
      ),
      MenuItem(
        name: 'Schezwan Chicken Boneless',
        description: 'Spicy stir-fried chicken in Schezwan sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Zed Chicken',
        description: 'Spicy grilled chicken with Zed sauce.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese Veg Starter',
    items: [
      MenuItem(
        name: 'American Corn Salt & Pepper',
        description: 'Crispy corn kernels seasoned with salt and pepper.',
        price: 220,
      ),
      MenuItem(
        name: 'Baby Corn Chilly',
        description: 'Spicy stir-fry with tender baby corn.',
        price: 220,
      ),
      MenuItem(
        name: 'Crispy Chilli Potato',
        description: 'Spicy potato fries with a crispy coating.',
        price: 190,
      ),
      MenuItem(
        name: 'French Fries',
        description: 'Crispy potato sticks, perfect for snacking or side dish.',
        price: 120,
      ),
      MenuItem(
        name: 'Mushroom Chilli',
        description: 'Spicy mushroom stir-fry with chili peppers.',
        price: 240,
      ),
      MenuItem(
        name: 'Mushroom Salt & Pepper',
        description: 'Crispy mushrooms seasoned with salt and pepper.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer 65',
        description: 'Spicy Indian paneer appetizer with crunchy coating.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Chilli',
        description: 'Spicy Indo-Chinese dish with paneer in chili sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Pakoda',
        description: 'Crispy fried Indian cheese fritters.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Manchurian',
        description: 'Vegetable balls in savory, tangy Manchurian sauce.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoori Non-Veg Starters',
    items: [
      MenuItem(
        name: 'Abu Chilli Kabab',
        description: 'Spicy grilled meat skewers with a kick.',
        price: 230,
      ),
      MenuItem(
        name: 'Chef Choice Special Kabab',
        description: 'Tender grilled kabab with assorted spices and flavors.',
        price: 430,
      ),
      MenuItem(
        name: 'Chicken Chuza Full',
        description: 'Chicken and rice cooked in aromatic spices.',
        price: 450,
      ),
      MenuItem(
        name: 'Chicken Chuza Half',
        description: 'Grilled chicken seasoned with aromatic spices, served half portion.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Hara Bhara Kabab',
        description: 'Spiced chicken kebabs with green herbs and spinach.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Reshmi Kabab',
        description: 'Tender chicken skewers marinated in creamy spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Sheek Kabab',
        description: 'Spiced minced chicken skewers grilled to perfection.',
        price: 220,
      ),
      MenuItem(
        name: 'Chicken Tikka Kabab',
        description: 'Marinated grilled chicken skewers with aromatic Indian spices.',
        price: 220,
      ),
      MenuItem(
        name: 'Chilli Milli Kabab',
        description: 'Spicy kebabs with a flavorful kick.',
        price: 240,
      ),
      MenuItem(
        name: 'Chinese Tikka Kabab',
        description: 'Chinese marinated kababs with a spicy twist.',
        price: 250,
      ),
      MenuItem(
        name: 'Dori Kabab Chicken With Mutton',
        description: 'Grilled chicken and mutton skewers with aromatic spices.',
        price: 450,
      ),
      MenuItem(
        name: 'Lemon Kabab',
        description: 'Tangy grilled kababs with lemon zest and herbs.',
        price: 240,
      ),
      MenuItem(
        name: 'Murg Achari Kabab',
        description: 'Spiced chicken kebabs with pickled flavors.',
        price: 220,
      ),
      MenuItem(
        name: 'Murg Angara Kabab',
        description: 'Spicy grilled chicken kebabs with smoky flavor.',
        price: 300,
      ),
      MenuItem(
        name: 'Murg Dahi Wala',
        description: 'Creamy chicken curry in yogurt sauce.',
        price: 350,
      ),
      MenuItem(
        name: 'Murg Kasturi Kabab',
        description: 'Tender chicken marinated in aromatic spices, grilled to perfection.',
        price: 240,
      ),
      MenuItem(
        name: 'Murg Lahsuni Tikka Kabab',
        description: 'Garlic-marinated grilled chicken kebabs.',
        price: 250,
      ),
      MenuItem(
        name: 'Murg Malai Tikka Kabab',
        description: 'Creamy marinated chicken skewers, grilled to perfection.',
        price: 269,
      ),
      MenuItem(
        name: 'Murg Mastana Kabab',
        description: 'Tender chicken kebabs marinated in flavorful Indian spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Murg Peshawari',
        description: 'Peshawari chicken marinated in aromatic spices and grilled.',
        price: 300,
      ),
      MenuItem(
        name: 'Murg Shabnami Kabab',
        description: 'Tender chicken kabab marinated with flavorful spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Murg Sophia Kabab',
        description: 'Grilled chicken kebabs with a hint of exotic flavors.',
        price: 240,
      ),
      MenuItem(
        name: 'Murg Tikka Kali Mirch Kabab',
        description: 'Spicy grilled chicken skewers with black pepper.',
        price: 250,
      ),
      MenuItem(
        name: 'Mutton Shami Kabab',
        description: 'Spiced minced mutton patty, shallow-fried.',
        price: 500,
      ),
      MenuItem(
        name: 'Tandoori Chicken Full',
        description: 'Spicy marinated grilled chicken with aromatic Indian spices.',
        price: 420,
      ),
      MenuItem(
        name: 'Tandoori Chicken Half',
        description: 'Spiced grilled chicken, tender and flavorful.',
        price: 230,
      ),
      MenuItem(
        name: 'Tandoori Malai Prawn',
        description: 'Tandoori prawns in creamy marinade.',
        price: 450,
      ),
      MenuItem(
        name: 'Tandoori Prawn',
        description: 'Spicy grilled prawns with Indian spices.',
        price: 430,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoori Veg Starters',
    items: [
      MenuItem(
        name: 'Mushroom Tikka Kabab',
        description: 'Grilled mushroom skewers with Indian spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Malai Tikka Kabab',
        description: 'Marinated cottage cheese skewers with creamy marinade.',
        price: 240,
      ),
      MenuItem(
        name: 'Paneer Multani Kabab',
        description: 'Paneer cubes marinated in aromatic spices and grilled to perfection.',
        price: 300,
      ),
      MenuItem(
        name: 'Paneer Rap Rice',
        description: 'Crispy paneer with aromatic rice and flavorful spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Paneer Sheek Kabab',
        description: 'Grilled Indian cottage cheese skewers with aromatic spices.',
        price: 270,
      ),
      MenuItem(
        name: 'Paneer Tikka Kabab',
        description: 'Grilled Indian cheese with aromatic spices and vegetables.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Hara Bhara Kabab',
        description: 'Green veggie kebabs with aromatic Indian spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Sheek Kabab',
        description: 'Grilled vegetable skewers with aromatic spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Tandoori Salad',
        description: 'Grilled veggies and spices with a tangy yogurt dressing.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Fried Rice',
    items: [
      MenuItem(
        name: 'Chicken Fried Rice',
        description: 'Savory stir-fried rice with chicken and vegetables.',
        price: 160,
      ),
      MenuItem(
        name: 'Chicken Schezwan Fried Rice',
        description: 'Spicy fried rice with chicken and Schezwan sauce.',
        price: 170,
      ),
      MenuItem(
        name: 'Egg Fried Rice',
        description: 'Savory fried rice with scrambled eggs. (Contains egg)',
        price: 150,
      ),
      MenuItem(
        name: 'Mixed Non-Veg Fried Rice',
        description: 'Savory fried rice with mixed meats and vegetables.',
        price: 230,
      ),
      MenuItem(
        name: 'Mixed Veg Fried Rice',
        description: 'Colorful blend of vegetables and rice stir-fried together.',
        price: 180,
      ),
      MenuItem(
        name: 'Mushroom Fried Rice',
        description: 'Savory fried rice with flavorful mushrooms.',
        price: 180,
      ),
      MenuItem(
        name: 'Paneer Fried Rice',
        description: 'Vegetarian fried rice with paneer cubes.',
        price: 180,
      ),
      MenuItem(
        name: 'Prawns Fried Rice',
        description: 'Savory fried rice with succulent prawns.',
        price: 250,
      ),
      MenuItem(
        name: 'Veg Fried Rice',
        description: 'Vegetarian fried rice with assorted vegetables and savory seasonings.',
        price: 130,
      ),
      MenuItem(
        name: 'Veg Schezwan Fried Rice',
        description: 'Spicy vegetable fried rice with Schezwan sauce.',
        price: 140,
      ),
    ],
  ),
  MenuCategory(
    name: 'Noodles',
    items: [
      MenuItem(
        name: 'Chicken Hakka Noodles',
        description: 'Stir-fried noodles with chicken and veggies.',
        price: 180,
      ),
      MenuItem(
        name: 'Chicken Schezwan Hakka Noodles',
        description: 'Spicy stir-fried noodles with chicken in Schezwan sauce.',
        price: 180,
      ),
      MenuItem(
        name: 'Egg Hakka Noodles',
        description: 'Stir-fried egg noodles with vegetables in savory sauce.',
        price: 150,
      ),
      MenuItem(
        name: 'Mixed Non-Veg Hakka Noodles',
        description: 'Stir-fried noodles with mixed non-veg ingredients.',
        price: 220,
      ),
      MenuItem(
        name: 'Mixed Veg Hakka Noodles',
        description: 'Vegetarian noodles with assorted vegetables and savory sauce.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Hakka Noodles',
        description: 'Stir-fried noodles with mixed vegetables.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg Schezwan Hakka Noodles',
        description: 'Spicy vegetable noodles with Schezwan sauce.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Bread',
    items: [
      MenuItem(
        name: 'Butter Naan',
        description: 'Soft, fluffy Indian bread brushed with butter.',
        price: 60,
      ),
      MenuItem(
        name: 'Garlic Naan',
        description: 'Soft Indian bread infused with aromatic garlic flavor.',
        price: 70,
      ),
      MenuItem(
        name: 'Kashmiri Naan',
        description: 'Sweet stuffed naan with dried fruits and nuts.',
        price: 120,
      ),
      MenuItem(
        name: 'Masala Kulcha',
        description: 'Spiced Indian bread served with flavorful chickpea curry.',
        price: 70,
      ),
      MenuItem(
        name: 'Mutton Keema Naan',
        description: 'Flavorful minced mutton stuffed in soft naan bread.',
        price: 100,
      ),
      MenuItem(
        name: 'Naan',
        description: 'Soft, fluffy Indian bread perfect for dipping in curry.',
        price: 50,
      ),
      MenuItem(
        name: 'Paneer Bharwa Kulcha',
        description: 'Stuffed paneer flatbread, savory and flavorful.',
        price: 80,
      ),
      MenuItem(
        name: 'Shahi Naan',
        description: 'Fluffy Indian bread topped with nuts and raisins.',
        price: 120,
      ),
      MenuItem(
        name: 'Tandoori Butter Roti',
        description: 'Tandoori flatbread with a buttery finish.',
        price: 30,
      ),
      MenuItem(
        name: 'Tandoori Lachcha Paratha',
        description: 'Layered, flaky Indian bread cooked in tandoor.',
        price: 60,
      ),
      MenuItem(
        name: 'Tandoori Roti',
        description: 'Indian flatbread cooked in a tandoor oven.',
        price: 20,
      ),
      MenuItem(
        name: 'Tawa Lachcha Paratha',
        description: 'Flaky Indian flatbread cooked on griddle.',
        price: 30,
      ),
      MenuItem(
        name: 'Tawa Roti',
        description: 'Indian flatbread cooked on a griddle.',
        price: 10,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rice & Biryani',
    items: [
      MenuItem(
        name: 'Chicken Dum Biryani',
        description: 'Spiced rice with chicken, herbs, and aromatic spices.',
        price: 180,
      ),
      MenuItem(
        name: 'Egg Biryani',
        description: 'Savory spiced rice dish with hard-boiled eggs.',
        price: 140,
      ),
      MenuItem(
        name: 'Jeera Rice',
        description: 'Fragrant cumin rice dish from Indian cuisine.',
        price: 110,
      ),
      MenuItem(
        name: 'Kashmiri Pulao',
        description: 'Fragrant rice with nuts, fruits, and spices.',
        price: 180,
      ),
      MenuItem(
        name: 'Matar Pulao',
        description: 'Aromatic rice dish with peas and spices.',
        price: 150,
      ),
      MenuItem(
        name: 'Mutton Dum Biryani',
        description: 'Spiced mutton and rice dish with aromatic flavors.',
        price: 250,
      ),
      MenuItem(
        name: 'Paapi Pet Special Chicken Biryani',
        description: 'Spicy chicken biryani with aromatic flavors.',
        price: 260,
      ),
      MenuItem(
        name: 'Plain Basmati Rice',
        description: 'Fragrant fluffy white rice, perfect as a side dish.',
        price: 70,
      ),
      MenuItem(
        name: 'Veg Dum Biryani',
        description: 'Vegetarian biryani with assorted vegetables, fragrant spices, and herbs.',
        price: 150,
      ),
      MenuItem(
        name: 'Veg Pulao',
        description: 'Fragrant rice cooked with assorted vegetables and spices.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chicken Gravy',
    items: [
      MenuItem(
        name: 'Chicken Bharta',
        description: 'Spicy shredded chicken curry with aromatic spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Butter Masala',
        description: 'Creamy tomato-based curry with tender chicken pieces.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Chap',
        description: 'Spicy chicken dish with aromatic Indian spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Curry',
        description: 'Spicy and aromatic chicken stew with curry flavors.',
        price: 220,
      ),
      MenuItem(
        name: 'Chicken Hyderabadi',
        description: 'Spicy chicken curry with Hyderabadi flavors.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Latpat',
        description: 'Spicy chicken curry with a tangy flavor.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Masala',
        description: 'Spiced chicken curry with aromatic Indian flavors.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Punjabi',
        description: 'Spicy Indian chicken curry with aromatic Punjabi spices.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Tikka Lababdar',
        description: 'Creamy chicken tikka in rich tomato gravy.',
        price: 260,
      ),
      MenuItem(
        name: 'Handi Chicken',
        description: 'Creamy chicken curry cooked in traditional handi pot.',
        price: 300,
      ),
      MenuItem(
        name: 'Kadai Chicken',
        description: 'Spicy Indian chicken curry with bell peppers and onions.',
        price: 240,
      ),
      MenuItem(
        name: 'Murg Mughlai',
        description: 'Creamy chicken curry with nuts and aromatic spices.',
        price: 270,
      ),
      MenuItem(
        name: 'Murg Musallam',
        description: 'Whole roasted chicken marinated in rich spices.',
        price: 300,
      ),
      MenuItem(
        name: 'Murg Shahzani',
        description: 'Creamy chicken curry with nuts, raisins, and aromatic spices.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Mutton Curry',
    items: [
      MenuItem(
        name: 'Mutton Chap',
        description: 'Spicy mutton stir-fry with aromatic Indian spices.',
        price: 370,
      ),
      MenuItem(
        name: 'Mutton Curry',
        description: 'Spiced mutton stew with aromatic curry sauce.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Dahi Wala',
        description: 'Tender mutton cooked in creamy yogurt sauce.',
        price: 370,
      ),
      MenuItem(
        name: 'Mutton Kassa',
        description: 'Spicy Indian mutton curry with aromatic spices.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Korma',
        description: 'Rich and flavorful Indian mutton curry with aromatic spices.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Masala',
        description: 'Spicy Indian curry with tender mutton pieces.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Rezala',
        description: 'Creamy mutton curry with aromatic spices.',
        price: 370,
      ),
      MenuItem(
        name: 'Mutton Roghan Josh',
        description: 'Spiced Kashmiri mutton stew with yogurt and aromatic spices.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Saag Wala',
        description: 'Tender mutton cooked with spinach and aromatic spices.',
        price: 370,
      ),
    ],
  ),
  MenuCategory(
    name: 'Egg Gravy',
    items: [
      MenuItem(
        name: 'Egg Curry',
        description: 'Savory curry with hard-boiled eggs.',
        price: 110,
      ),
      MenuItem(
        name: 'Egg Masala',
        description: 'Spicy Indian curry with hard-boiled eggs.',
        price: 120,
      ),
      MenuItem(
        name: 'Egg Tadka',
        description: 'Spicy Indian scrambled eggs with onions and tomatoes.',
        price: 160,
      ),
      MenuItem(
        name: 'Omlet',
        description: 'Fluffy omelet with various fillings. (Contains egg)',
        price: 50,
      ),
    ],
  ),
  MenuCategory(
    name: 'Fish & Prawn Gravy',
    items: [
      MenuItem(
        name: 'Fish Curry Rehu',
        description: 'Delicious fish curry with aromatic spices and coconut milk.',
        price: 140,
      ),
      MenuItem(
        name: 'Fish Masala Rehu',
        description: 'Spicy fish curry with aromatic masala spices.',
        price: 160,
      ),
      MenuItem(
        name: 'Prawn Hyderabadi',
        description: 'Spicy prawns cooked in Hyderabadi-style gravy.',
        price: 370,
      ),
      MenuItem(
        name: 'Prawn Masala',
        description: 'Spicy prawns cooked in aromatic masala sauce.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Mushroom Gravy',
    items: [
      MenuItem(
        name: 'Kadai Mushroom',
        description: 'Spicy mushroom stir-fry with bell peppers and Indian spices.',
        price: 210,
      ),
      MenuItem(
        name: 'Mushroom Hyderabadi',
        description: 'Spicy mushroom curry with Hyderabadi flavors.',
        price: 210,
      ),
      MenuItem(
        name: 'Mushroom Masala',
        description: 'Spicy Indian dish with mushrooms in rich masala sauce.',
        price: 210,
      ),
      MenuItem(
        name: 'Mushroom Matar Masala',
        description: 'Creamy mushroom and pea curry with aromatic spices.',
        price: 220,
      ),
      MenuItem(
        name: 'Mushroom Paneer Masala',
        description: 'Creamy Indian dish with mushrooms, paneer cheese, and aromatic spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Mushroon Do Pyaza',
        description: 'Savory Indian mushroom dish with double the onions.',
        price: 210,
      ),
    ],
  ),
  MenuCategory(
    name: 'Paneer Gravy',
    items: [
      MenuItem(
        name: 'Kadai Paneer',
        description: 'Spicy Indian cottage cheese with bell peppers and tomatoes.',
        price: 200,
      ),
      MenuItem(
        name: 'Matar Paneer',
        description: 'Paneer and peas in creamy tomato curry.',
        price: 200,
      ),
      MenuItem(
        name: 'Palak Paneer',
        description: 'Spinach and paneer cheese in creamy Indian curry.',
        price: 210,
      ),
      MenuItem(
        name: 'Paneer Butter Masala',
        description: 'Creamy Indian dish with paneer in buttery tomato gravy.',
        price: 170,
      ),
      MenuItem(
        name: 'Paneer Do Pyaza',
        description: 'Paneer cooked with onions and spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Paneer Hyderabadi',
        description: 'Creamy paneer in spicy Hyderabadi gravy with aromatic spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Paneer Khas Pasand',
        description: 'Paneer in aromatic creamy sauce with nuts and raisins.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Shahzani',
        description: 'Creamy paneer in rich tomato-based gravy with aromatic spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Paneer Tikka Butter Masala',
        description: 'Creamy paneer tikka in rich buttery tomato gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Tikka Lababdar',
        description: 'Grilled paneer in creamy tomato gravy with aromatic spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Shahi Paneer',
        description: 'Creamy Indian paneer in rich, aromatic gravy.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Veg Gravy',
    items: [
      MenuItem(
        name: 'Aloo Dum Kashmiri',
        description: 'Spiced Kashmiri potatoes with aromatic gravy.',
        price: 170,
      ),
      MenuItem(
        name: 'Aloo Dum Punjabi',
        description: 'Spicy Punjabi potato curry with aromatic Indian spices.',
        price: 140,
      ),
      MenuItem(
        name: 'Aloo Jeera Dry',
        description: 'Potatoes cooked with cumin seeds; vegetarian Indian side dish.',
        price: 100,
      ),
      MenuItem(
        name: 'Aloo Palak',
        description: 'Potato and spinach curry.',
        price: 140,
      ),
      MenuItem(
        name: 'Gobi Matar Masala',
        description: 'Spiced cauliflower and peas in tomato-based curry sauce.',
        price: 160,
      ),
      MenuItem(
        name: 'Malai Kofta',
        description: 'Creamy cottage cheese dumplings in rich tomato-based gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Matar Masala',
        description: 'Spiced green peas curry.',
        price: 150,
      ),
      MenuItem(
        name: 'Mixed Veg',
        description: 'Assorted vegetables sautéed with garlic and herbs.',
        price: 170,
      ),
      MenuItem(
        name: 'Navratan Korma',
        description: 'Creamy Indian vegetable curry with nuts and fruits.',
        price: 250,
      ),
      MenuItem(
        name: 'Punjabi Kofta',
        description: 'Vegetarian meatballs in rich Punjabi curry.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Begum Bahar',
        description: 'Vegetarian dish with mixed vegetables and aromatic spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Hyderabadi',
        description: 'Spicy mixed vegetable curry with aromatic Hyderabadi flavors.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Jaipuri',
        description: 'Mixed vegetables in spicy tomato-based gravy with Indian spices.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Jhal Fry',
        description: 'Spicy mixed vegetable stir-fry with aromatic spices.',
        price: 160,
      ),
      MenuItem(
        name: 'Veg Kofta',
        description: 'Vegetarian meatballs in rich tomato gravy.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Kundan Masala',
        description: 'Vegetarian dish with mixed vegetables in spicy masala sauce.',
        price: 180,
      ),
      MenuItem(
        name: 'Veg Pakeeza',
        description: 'Vegetarian stir-fried vegetables with aromatic spices.',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dal',
    items: [
      MenuItem(
        name: 'Black Dal Tadka',
        description: 'Creamy Indian lentils with aromatic tempering of spices.',
        price: 110,
      ),
      MenuItem(
        name: 'Dal Makhani',
        description: 'Creamy black lentils cooked with spices and butter.',
        price: 130,
      ),
      MenuItem(
        name: 'Dal Quraishi',
        description: 'Spicy lentil curry with aromatic spices.',
        price: 150,
      ),
      MenuItem(
        name: 'Yellow Dal Fry',
        description: 'Lentil stew with spices and herbs.',
        price: 80,
      ),
      MenuItem(
        name: 'Yellow Dal Tadka',
        description: 'Lentils cooked with spices, topped with tempered ghee.',
        price: 100,
      ),
    ],
  ),
  MenuCategory(
    name: 'Salad & Raita',
    items: [
      MenuItem(
        name: 'Green Salad',
        description: 'Fresh mix of lettuce, cucumber, avocado, and vinaigrette dressing',
        price: 40,
      ),
      MenuItem(
        name: 'Mixed Raita',
        description: 'Creamy yogurt with assorted veggies and spices.',
        price: 40,
      ),
      MenuItem(
        name: 'Onion Salad',
        description: 'Refreshing mix of thinly sliced onions with tangy dressing.',
        price: 20,
      ),
      MenuItem(
        name: 'Plain Curd',
        description: 'Creamy and tangy yogurt, a simple and refreshing side dish.',
        price: 40,
      ),
    ],
  ),
];

const List<MenuCategory> zaiquaMenu = [
  MenuCategory(
    name: 'Breads',
    items: [
      MenuItem(
        name: 'Butter Garlic Naan',
        description: 'Soft, fluffy naan with buttery garlic flavor.',
        price: 60,
      ),
      MenuItem(
        name: 'Butter Naan',
        description: 'Soft, fluffy Indian bread brushed with butter.',
        price: 50,
      ),
      MenuItem(
        name: 'Cheese Garlic Naan',
        description: 'Cheesy, garlicky Indian bread with melted cheese.',
        price: 60,
      ),
      MenuItem(
        name: 'Lachcha Paratha',
        description: 'Flaky, layered Indian bread; no egg.',
        price: 18,
      ),
      MenuItem(
        name: 'Masala Kulcha',
        description: 'Spiced Indian bread with filling, served with curry.',
        price: 60,
      ),
      MenuItem(
        name: 'Navratan Kulcha',
        description: 'Stuffed Indian bread with nine types of vegetables.',
        price: 70,
      ),
      MenuItem(
        name: 'Plain Naan',
        description: 'Soft, fluffy Indian bread; perfect for dipping and scooping.',
        price: 40,
      ),
      MenuItem(
        name: 'Rumali Butter Roti',
        description: 'Thin, flaky Indian flatbread brushed with butter.',
        price: 30,
      ),
      MenuItem(
        name: 'Rumali Roti',
        description: 'Thin Indian flatbread, soft and stretchy.',
        price: 20,
      ),
      MenuItem(
        name: 'Tandoori Butter Roti',
        description: 'Buttery tandoori flatbread with aromatic spices.',
        price: 30,
      ),
      MenuItem(
        name: 'Tandoori Roti',
        description: 'Soft, round Indian flatbread cooked in a tandoor oven.',
        price: 20,
      ),
    ],
  ),
  MenuCategory(
    name: 'Biryani',
    items: [
      MenuItem(
        name: 'BBQ Mandi',
        description: 'Slow-cooked rice with BBQ meat, aromatic Middle Eastern spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Chicken 65 Biryani',
        description: 'Spicy chicken biryani with aromatic flavors.',
        price: 250,
      ),
      MenuItem(
        name: 'Chicken Biryani',
        description: 'Spiced rice with tender chicken pieces, aromatic Indian flavors.',
        price: 180,
      ),
      MenuItem(
        name: 'Mutton Biryani',
        description: 'Spiced rice with tender mutton pieces.',
        price: 350,
      ),
      MenuItem(
        name: 'Mutton Biryani Special',
        description: 'Spicy rice dish with tender mutton pieces.',
        price: 390,
      ),
      MenuItem(
        name: 'Shahi Paneer Biryani',
        description: 'Rich biryani with paneer, nuts, and aromatic spices.',
        price: 200,
      ),
      MenuItem(
        name: 'Speical Tandoori Handi Biryani',
        description: 'Tantalizing tandoori biryani with assorted meats and aromatic spices.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Shawarma',
    items: [
      MenuItem(
        name: 'Classic Shawarma',
        description: 'Sliced meat wrapped in pita with veggies and sauce.',
        price: 80,
      ),
      MenuItem(
        name: 'Hot Dog Shawarma',
        description: 'Spiced sausage in pita topped with veggies and sauce.',
        price: 90,
      ),
      MenuItem(
        name: 'Lachcha Shawarma',
        description: 'Flavorful spiced meat wrapped in crispy, layered flatbread.',
        price: 90,
      ),
      MenuItem(
        name: 'Shawarma Plate',
        description: 'Grilled meat, rice, veggies, and sauce on a plate.',
        price: 150,
      ),
      MenuItem(
        name: 'Shawarma Salad',
        description: 'Fresh greens topped with flavorful shawarma slices and tangy dressing.',
        price: 150,
      ),
      MenuItem(
        name: 'Special Shawarma Salad',
        description: 'Fresh salad with tender shawarma meat and flavorful dressing.',
        price: 180,
      ),
      MenuItem(
        name: 'Zaiqua Special Shawarma',
        description: 'Delicious shawarma with a unique blend of flavors.',
        price: 100,
      ),
    ],
  ),
  MenuCategory(
    name: 'Soup (Veg)',
    items: [
      MenuItem(
        name: 'Cream of Soup',
        description: 'Smooth and creamy soup with rich flavors and seasonings.',
        price: 80,
      ),
      MenuItem(
        name: 'Lemon Coriander Soup',
        description: 'Refreshing soup with tangy lemon and aromatic coriander.',
        price: 70,
      ),
      MenuItem(
        name: 'Veg. Clear Soup',
        description: 'Light and flavorful vegetable broth with fresh vegetables.',
        price: 60,
      ),
      MenuItem(
        name: 'Veg. Hot n Sour Soup',
        description: 'Spicy vegetable soup with tangy flavors.',
        price: 70,
      ),
      MenuItem(
        name: 'Veg. Monchow Soup',
        description: 'Vegetarian soup with noodles, vegetables, and savory flavors.',
        price: 70,
      ),
    ],
  ),
  MenuCategory(
    name: 'Soup (Non-veg)',
    items: [
      MenuItem(
        name: 'Chicken Clear Soup',
        description: 'Light and flavorful broth with tender chicken pieces.',
        price: 100,
      ),
      MenuItem(
        name: 'Chicken Hot n Sour Soup',
        description: 'Spicy and tangy soup with chicken and vegetables.',
        price: 100,
      ),
      MenuItem(
        name: 'Chicken Lung Fung Soup',
        description: 'Chinese soup with chicken, mushrooms, and vegetables.',
        price: 120,
      ),
      MenuItem(
        name: 'Chicken Monchow Soup',
        description: 'Savory Chinese chicken soup with veggies and noodles.',
        price: 100,
      ),
      MenuItem(
        name: 'Cream of Chicken Soup',
        description: 'Creamy soup with tender chicken pieces.',
        price: 120,
      ),
    ],
  ),
  MenuCategory(
    name: 'Momos',
    items: [
      MenuItem(
        name: 'Chicken Fried Momos',
        description: 'Fried dumplings filled with seasoned chicken.',
        price: 120,
      ),
      MenuItem(
        name: 'Chicken Steam Momos',
        description: 'Steamed chicken-filled dumplings.',
        price: 100,
      ),
      MenuItem(
        name: 'Paneer Fried Momos',
        description: 'Crispy fried dumplings filled with paneer, a vegetarian delight.',
        price: 120,
      ),
      MenuItem(
        name: 'Paneer Steam Momos',
        description: 'Soft and flavorful vegetarian paneer-filled dumplings.',
        price: 100,
      ),
      MenuItem(
        name: 'Veg Fried Momos',
        description: 'Crispy vegetable-filled dumplings, perfect for dipping.',
        price: 100,
      ),
      MenuItem(
        name: 'Veg Steam Momos',
        description: 'Steamed vegetable dumplings served with dipping sauce.',
        price: 80,
      ),
    ],
  ),
  MenuCategory(
    name: 'Noodles',
    items: [
      MenuItem(
        name: 'Chicken Chilly Garlic Noodles',
        description: 'Spicy chicken stir-fry with garlic noodles.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Hakka Noodles',
        description: 'Stir-fried noodles with chicken and veggies.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Hong Kong Noodles',
        description: 'Stir-fried noodles with chicken and vegetables.',
        price: 160,
      ),
      MenuItem(
        name: 'Chicken Noodles',
        description: 'Tender chicken with savory noodles in flavorful broth.',
        price: 130,
      ),
      MenuItem(
        name: 'Chicken Schezwan Noodles',
        description: 'Spicy stir-fried noodles with chicken and Schezwan sauce.',
        price: 160,
      ),
      MenuItem(
        name: 'Chicken Singapori Noodles',
        description: 'Spicy stir-fried noodles with chicken and vegetables.',
        price: 150,
      ),
      MenuItem(
        name: 'Egg Chicken Noodles',
        description: 'Savory stir-fried noodles with chicken and scrambled eggs.',
        price: 150,
      ),
      MenuItem(
        name: 'Egg Noodles',
        description: 'Contains egg. Classic pasta dish made with egg-based noodles.',
        price: 100,
      ),
      MenuItem(
        name: 'Veg Noodles',
        description: 'Stir-fried noodles with mixed vegetables.',
        price: 90,
      ),
      MenuItem(
        name: 'Veg. Chilly Garlic Noodles',
        description: 'Spicy garlic noodles with fresh veggies.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg. Hakka Noodles',
        description: 'Stir-fried vegetarian noodles with veggies and aromatic seasonings.',
        price: 130,
      ),
      MenuItem(
        name: 'Veg. Hongkong Noodles',
        description: 'Stir-fried vegetarian noodles with Hong Kong-style seasoning.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg. Schezwan Noodles',
        description: 'Spicy vegetarian noodles with Schezwan sauce.',
        price: 120,
      ),
      MenuItem(
        name: 'Veg. Singapuri Noodles',
        description: 'Vegetarian Singaporean-style noodles with vegetables and savory sauce.',
        price: 130,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rolls',
    items: [
      MenuItem(
        name: 'Chicken Mambo Mayo Roll',
        description: 'Chicken and mayo in a flavorful roll.',
        price: 110,
      ),
      MenuItem(
        name: 'Chicken Mambo Roll',
        description: 'Savory chicken and vegetable filling in crispy pastry roll.',
        price: 100,
      ),
      MenuItem(
        name: 'Chicken Mayo Roll',
        description: 'Chicken salad with mayonnaise in a soft roll.',
        price: 60,
      ),
      MenuItem(
        name: 'Chicken Roll',
        description: 'Savory chicken wrapped in soft flatbread.',
        price: 50,
      ),
      MenuItem(
        name: 'Double Egg Chicken Mayo Roll',
        description: 'Contains egg. Chicken and mayo in a double egg roll.',
        price: 80,
      ),
      MenuItem(
        name: 'Double Egg Chicken Roll',
        description: 'Contains egg, rolled with savory chicken filling.',
        price: 70,
      ),
      MenuItem(
        name: 'Egg Chicken Mayo Roll',
        description: 'Chicken mayo filling in a soft egg roll.',
        price: 70,
      ),
      MenuItem(
        name: 'Egg Chicken Roll',
        description: 'Savory chicken wrapped in fluffy egg-infused flatbread.',
        price: 60,
      ),
      MenuItem(
        name: 'Paneer Mayo Roll',
        description: 'Paneer and mayo filling in a flavorful roll.',
        price: 70,
      ),
      MenuItem(
        name: 'Paneer Roll',
        description: 'Spiced paneer wrapped in flatbread with sauces and veggies.',
        price: 60,
      ),
    ],
  ),
  MenuCategory(
    name: 'Fried Rice',
    items: [
      MenuItem(
        name: 'Chicken Fried Rice',
        description: 'Savory fried rice with tender chicken pieces.',
        price: 130,
      ),
      MenuItem(
        name: 'Chicken Hong Kong Fried Rice',
        description: 'Savory fried rice with tender chicken and vegetables.',
        price: 170,
      ),
      MenuItem(
        name: 'Chicken Schezwan Fried Rice',
        description: 'Spicy chicken stir-fry with vegetables and rice.',
        price: 160,
      ),
      MenuItem(
        name: 'Chicken Singapuri Fried Rice',
        description: 'Spicy fried rice with chicken and Asian flavors.',
        price: 170,
      ),
      MenuItem(
        name: 'Egg Chicken Fried Rice',
        description: 'Flavorful fried rice with chicken and scrambled eggs.',
        price: 150,
      ),
      MenuItem(
        name: 'Egg Fried Rice',
        description: 'Stir-fried rice with scrambled eggs.',
        price: 110,
      ),
      MenuItem(
        name: 'Veg Fried Rice',
        description: 'Vegetarian fried rice with vegetables and savory seasonings.',
        price: 100,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Veg)',
    items: [
      MenuItem(
        name: 'Baby Corn Chilly',
        description: 'Spicy stir-fried baby corn with chili peppers.',
        price: 160,
      ),
      MenuItem(
        name: 'Baby Corn Manchurian',
        description: 'Crispy baby corn in tangy Manchurian sauce.',
        price: 160,
      ),
      MenuItem(
        name: 'Garlic Paneer',
        description: 'Crispy paneer cubes tossed in fragrant garlic sauce.',
        price: 180,
      ),
      MenuItem(
        name: 'Gobi 65',
        description: 'Spicy fried cauliflower bites with Indian spices.',
        price: 140,
      ),
      MenuItem(
        name: 'Mushroom 65',
        description: 'Crispy fried mushrooms with spicy Indian flavors.',
        price: 180,
      ),
      MenuItem(
        name: 'Paneer 65',
        description: 'Spicy Indian paneer fritters.',
        price: 180,
      ),
      MenuItem(
        name: 'Paneer Chilly',
        description: 'Spicy Indian dish with fried paneer cubes in chilli sauce.',
        price: 180,
      ),
      MenuItem(
        name: 'Paneer Honey Chilly',
        description: 'Sweet and spicy paneer stir-fry with honey glaze.',
        price: 200,
      ),
      MenuItem(
        name: 'Paneer Manchurian',
        description: 'Crispy paneer in tangy, spicy Indo-Chinese sauce.',
        price: 180,
      ),
      MenuItem(
        name: 'Paneer Pakoda',
        description: 'Crispy fried Indian cheese fritters.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg 65',
        description: 'Spicy vegetarian version of chicken 65.',
        price: 120,
      ),
      MenuItem(
        name: 'Veg Manchurian',
        description: 'Vegetable balls in savory Chinese sauce.',
        price: 100,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Non-Veg)',
    items: [
      MenuItem(
        name: '8 To 8 Chicken',
        description: 'Tender chicken pieces with aromatic spices and herbs.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken 555',
        description: 'Spicy Indian fried chicken dish with aromatic flavors.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken 65 (Bone)',
        description: 'Spicy fried chicken pieces with bone.',
        price: 180,
      ),
      MenuItem(
        name: 'Chicken 65 (Boneless)',
        description: 'Spicy fried chicken bites with Indian flavors.',
        price: 220,
      ),
      MenuItem(
        name: 'Chicken Chilly (Bone) Dry',
        description: 'Spicy bone-in chicken stir-fry with peppers and onions.',
        price: 190,
      ),
      MenuItem(
        name: 'Chicken Chilly (Bone) Gravy',
        description: 'Spicy bone-in chicken in flavorful chili gravy.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Chilly (Boneless) Dry',
        description: 'Spicy boneless chicken stir-fry with peppers and onions.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Chilly (Boneless) Gravy',
        description: 'Spicy boneless chicken in flavorful chili-infused gravy.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Lollipop',
        description: 'Fried chicken drumettes with a savory sauce for dipping.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Manchurian (Bone)',
        description: 'Crispy bone-in chicken in tangy Manchurian sauce.',
        price: 180,
      ),
      MenuItem(
        name: 'Chicken Manchurian (Boneless)',
        description: 'Spicy boneless chicken in tangy Manchurian sauce.',
        price: 200,
      ),
      MenuItem(
        name: 'Chicken Pakoda',
        description: 'Crispy fried chicken bites with Indian spices.',
        price: 180,
      ),
      MenuItem(
        name: 'Chilly Coriander Chicken',
        description: 'Spicy chicken with refreshing coriander flavor.',
        price: 220,
      ),
      MenuItem(
        name: 'Chilly Wings',
        description: 'Spicy chicken wings with a kick.',
        price: 210,
      ),
      MenuItem(
        name: 'Dragon Chicken',
        description: 'Spicy stir-fried chicken with a fiery flavor profile.',
        price: 230,
      ),
      MenuItem(
        name: 'Dragon Wings',
        description: 'Spicy chicken wings with fiery flavor.',
        price: 220,
      ),
      MenuItem(
        name: 'Garlic Chicken',
        description: 'Savory chicken dish with flavorful garlic seasoning.',
        price: 220,
      ),
      MenuItem(
        name: 'Ginger Chicken',
        description: 'Tender chicken stir-fried with zesty ginger and vegetables.',
        price: 240,
      ),
      MenuItem(
        name: 'Leg Fry (4pc)',
        description: 'Crispy fried chicken legs, 4 pieces.',
        price: 220,
      ),
      MenuItem(
        name: 'Lemon Chicken',
        description: 'Tangy and savory chicken with zesty lemon sauce.',
        price: 200,
      ),
      MenuItem(
        name: 'Pepper Chicken Bone',
        description: 'Spicy grilled chicken with pepper seasoning.',
        price: 240,
      ),
      MenuItem(
        name: 'Peri-Peri Chicken',
        description: 'Spicy grilled chicken marinated in peri-peri sauce.',
        price: 250,
      ),
      MenuItem(
        name: 'Schezwan Chicken',
        description: 'Spicy stir-fried chicken in Szechuan sauce.',
        price: 230,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoori Starter (Veg.)',
    items: [
      MenuItem(
        name: 'Paneer Malai Tikka',
        description: 'Grilled cottage cheese with creamy marinade.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Tikka',
        description: 'Grilled Indian cheese with spices and veggies.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Tandoori Starter (Non-veg)',
    items: [
      MenuItem(
        name: 'Chicken Banjara',
        description: 'Tender chicken cooked in fragrant Indian spices and yogurt sauce.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Tikka',
        description: 'Marinated grilled chicken with Indian spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Hariyali Kebab',
        description: 'Spiced green herb marinated grilled kebabs.',
        price: 260,
      ),
      MenuItem(
        name: 'Kalmi Kebab',
        description: 'Tender marinated chicken kebabs with aromatic spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Malai Kebab',
        description: 'Creamy marinated grilled kebabs.',
        price: 250,
      ),
      MenuItem(
        name: 'Pahadi Kebab',
        description: 'Spicy grilled mountain-style kebabs with aromatic herbs.',
        price: 250,
      ),
      MenuItem(
        name: 'Reshmi Kebab',
        description: 'Tender chicken kebabs marinated in creamy yogurt and spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Tandoori Chicken',
        description: 'Spiced grilled chicken with traditional Indian flavors.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Main Course (Veg)',
    items: [
      MenuItem(
        name: 'Kadhai Paneer',
        description: 'Spicy Indian cottage cheese cooked with bell peppers and tomatoes.',
        price: 230,
      ),
      MenuItem(
        name: 'Kaju Curry',
        description: 'Creamy cashew curry with aromatic Indian spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Methi Chaman',
        description: 'Paneer and fenugreek in creamy gravy.',
        price: 250,
      ),
      MenuItem(
        name: 'Mixed Veg.',
        description: 'Colorful medley of fresh vegetables, stir-fried to perfection.',
        price: 120,
      ),
      MenuItem(
        name: 'Paneer Butter Masala',
        description: 'Creamy Indian dish with paneer in buttery tomato gravy.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Dopyaza',
        description: 'Paneer and onions in spiced tomato gravy.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Hyderabadi',
        description: 'Creamy paneer in spicy Hyderabadi gravy with aromatic spices.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Kolhapuri',
        description: 'Spicy Indian dish with paneer and Kolhapuri masala.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Tikka Butter Masala',
        description: 'Creamy paneer tikka in rich buttery tomato gravy.',
        price: 270,
      ),
      MenuItem(
        name: 'Veg Kolhapuri',
        description: 'Spicy mixed vegetable curry with aromatic Indian spices.',
        price: 150,
      ),
      MenuItem(
        name: 'Veg. Kofta Curry',
        description: 'Vegetarian dumplings in rich tomato curry sauce.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Main Course (Non-Veg)',
    items: [
      MenuItem(
        name: 'Bhuna Chicken',
        description: 'Spicy, tangy Indian chicken curry with aromatic spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Butter Chicken',
        description: 'Creamy tomato-based chicken curry with aromatic spices.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Afghani',
        description: 'Tender chicken marinated in flavorful Afghan spices, grilled to perfection.',
        price: 260,
      ),
      MenuItem(
        name: 'Chicken Dopyaza',
        description: 'Chicken with double the onions for bold flavor.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Jaipuri',
        description: 'Spicy Indian chicken curry with peppers and onions.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Kolhapuri',
        description: 'Spicy Indian chicken curry with aromatic Kolhapuri masala.',
        price: 240,
      ),
      MenuItem(
        name: 'Hyderabadi Chicken',
        description: 'Spicy Indian chicken curry with aromatic flavors.',
        price: 240,
      ),
      MenuItem(
        name: 'Kadai Chicken',
        description: 'Spicy Indian chicken stir-fry with peppers and onions.',
        price: 240,
      ),
      MenuItem(
        name: 'Methi Chicken',
        description: 'Fragrant chicken curry with fenugreek leaves.',
        price: 230,
      ),
      MenuItem(
        name: 'Mughlai Chicken',
        description: 'Rich and creamy North Indian chicken curry.',
        price: 250,
      ),
      MenuItem(
        name: 'Murg Maharaja',
        description: 'Rich and flavorful Indian chicken curry with aromatic spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Punjabi Chicken',
        description: 'Spicy North Indian chicken curry with fragrant spices.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Salad',
    items: [
      MenuItem(
        name: 'Green Salad',
        description: 'Fresh mix of lettuce, cucumber, tomato, and vinaigrette dressing',
        price: 40,
      ),
    ],
  ),
];

const List<MenuCategory> paapiPetThreeMenu = [
  MenuCategory(
    name: 'MANDI',
    items: [
      MenuItem(
        name: 'COMBO MANDI (FULL)',
        description: '',
        price: 1300,
      ),
      MenuItem(
        name: 'MIXED MANDI (FULL)',
        description: '',
        price: 1000,
      ),
      MenuItem(
        name: 'MURG ALFAHAM MANDI (FULL)',
        description: '',
        price: 840,
      ),
      MenuItem(
        name: 'MURG ALFAHAM MANDI (HALF)',
        description: '',
        price: 440,
      ),
      MenuItem(
        name: 'MURG ANGARA MANDI (FULL)',
        description: '',
        price: 850,
      ),
      MenuItem(
        name: 'MURG ANGARA MANDI (HALF)',
        description: '',
        price: 450,
      ),
      MenuItem(
        name: 'MURG BARBEQUE MANDI (FULL)',
        description: '',
        price: 840,
      ),
      MenuItem(
        name: 'MURG BARBEQUE MANDI (HALF)',
        description: '',
        price: 440,
      ),
      MenuItem(
        name: 'MURG JUICY MANDI (FULL)',
        description: '',
        price: 840,
      ),
      MenuItem(
        name: 'MURG JUICY MANDI (HALF)',
        description: '',
        price: 440,
      ),
      MenuItem(
        name: 'MURG MANDI (FULL)',
        description: '',
        price: 760,
      ),
      MenuItem(
        name: 'MURG MANDI (HALF)',
        description: '',
        price: 400,
      ),
      MenuItem(
        name: 'MURG TIKKA MANDI (FULL)',
        description: '',
        price: 780,
      ),
      MenuItem(
        name: 'MURG TIKKA MANDI (HALF)',
        description: '',
        price: 410,
      ),
      MenuItem(
        name: 'MUTTON GHEE ROAST MANDI (FULL)',
        description: '',
        price: 1100,
      ),
      MenuItem(
        name: 'MUTTON GHEE ROAST MANDI (HALF)',
        description: '',
        price: 600,
      ),
      MenuItem(
        name: 'MUTTON JUICY MANDI (FULL)',
        description: '',
        price: 1100,
      ),
      MenuItem(
        name: 'MUTTON JUICY MANDI (HALF)',
        description: '',
        price: 600,
      ),
      MenuItem(
        name: 'MUTTON NAMKEEN GOSHT MANDI (FULL)',
        description: '',
        price: 1150,
      ),
      MenuItem(
        name: 'MUTTON NAMKEEN GOSHT MANDI (HALF)',
        description: '',
        price: 600,
      ),
      MenuItem(
        name: 'MUTTON ROAST MANDI (FULL)',
        description: '',
        price: 1050,
      ),
      MenuItem(
        name: 'MUTTON ROAST MANDI (HALF)',
        description: '',
        price: 550,
      ),
      MenuItem(
        name: 'MUTTON SHAHI JUICY MANDI (FULL)',
        description: '',
        price: 1150,
      ),
      MenuItem(
        name: 'MUTTON SHAHI JUICY MANDI (HALF)',
        description: '',
        price: 600,
      ),
      MenuItem(
        name: 'PRAWN MANDI (FULL)',
        description: '',
        price: 1000,
      ),
      MenuItem(
        name: 'PRAWN MANDI (HALF)',
        description: '',
        price: 530,
      ),
    ],
  ),
  MenuCategory(
    name: 'SOUP : VEG',
    items: [
      MenuItem(
        name: 'VEG CLEAR SOUP',
        description: '',
        price: 120,
      ),
      MenuItem(
        name: 'VEG HOT & SOUR SOUP',
        description: '',
        price: 130,
      ),
      MenuItem(
        name: 'VEG HOT GARLIC SOUP',
        description: '',
        price: 130,
      ),
      MenuItem(
        name: 'VEG LEMON CORIANDER SOUP',
        description: '',
        price: 130,
      ),
      MenuItem(
        name: 'VEG MANCHOW SOUP',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'VEG NOODLES SOUP',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'VEG SWEET CORN SOUP',
        description: '',
        price: 140,
      ),
    ],
  ),
  MenuCategory(
    name: 'SOUP : NON VEG',
    items: [
      MenuItem(
        name: 'CHICKEN CLEAR SOUP',
        description: '',
        price: 140,
      ),
      MenuItem(
        name: 'CHICKEN HOT & SOUR SOUP',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'CHICKEN HOT GARLIC SOUP',
        description: '',
        price: 160,
      ),
      MenuItem(
        name: 'CHICKEN LEMON CORIANDER SOUP',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'CHICKEN MANCHOW SOUP',
        description: '',
        price: 170,
      ),
      MenuItem(
        name: 'CHICKEN NOODLES SOUP',
        description: '',
        price: 170,
      ),
      MenuItem(
        name: 'CHICKEN SWEET CORN SOUP',
        description: '',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'SALAD & PAPAD',
    items: [
      MenuItem(
        name: 'CUCUMBER SALAD',
        description: '',
        price: 50,
      ),
      MenuItem(
        name: 'GREEN SALAD',
        description: '',
        price: 60,
      ),
      MenuItem(
        name: 'MASALA PAPAD',
        description: '',
        price: 60,
      ),
      MenuItem(
        name: 'MIX RAITA',
        description: '',
        price: 60,
      ),
      MenuItem(
        name: 'ONION SALAD',
        description: '',
        price: 40,
      ),
      MenuItem(
        name: 'PLAIN CURD',
        description: '',
        price: 50,
      ),
      MenuItem(
        name: 'ROASTED PAPAD / FRIED PAPAD',
        description: '',
        price: 40,
      ),
    ],
  ),
  MenuCategory(
    name: 'NOODLES: NON VEG',
    items: [
      MenuItem(
        name: 'CHICKEN HAKKA NOODLES',
        description: '',
        price: 180,
      ),
      MenuItem(
        name: 'CHICKEN HONG KONG HAKKA NOODLES',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'CHICKEN SCHEZWAN NOODLES',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'EGG HAKKA NOODLES',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'NON VEG MIXED HÄKKA NOODLES',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'PRAWN HAKKA NOODLES',
        description: '',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'NOODLES: VEG',
    items: [
      MenuItem(
        name: 'BABY CORN HAKKA NOODLES',
        description: '',
        price: 190,
      ),
      MenuItem(
        name: 'MIXED VEG HAKKA NOODLES',
        description: '',
        price: 220,
      ),
      MenuItem(
        name: 'MUSHROOM HAKKA NOODLES',
        description: '',
        price: 190,
      ),
      MenuItem(
        name: 'PANEER HAKKA NOODLES',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'VEG HAKKA NOODLES',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'VEG SCHEZWAN NOODLES',
        description: '',
        price: 160,
      ),
    ],
  ),
  MenuCategory(
    name: 'RICE: NON VEG',
    items: [
      MenuItem(
        name: 'CHICKEN FRIED RICE',
        description: '',
        price: 180,
      ),
      MenuItem(
        name: 'CHICKEN SCHEZWAN FRIED RICE',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'EGG FRIED RICE',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'MIX NON VEG FRIED RICE',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'PRAWN FRIED RICE',
        description: '',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'RICE: VEG',
    items: [
      MenuItem(
        name: 'MIX VEG FRIED RICE',
        description: '',
        price: 220,
      ),
      MenuItem(
        name: 'PANEER FRIED RICE',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'VEG FRIED RICE',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'VEG SCHEZWAN FRIED RICE',
        description: '',
        price: 160,
      ),
    ],
  ),
  MenuCategory(
    name: 'CHINESE STARTER: NON VEG',
    items: [
      MenuItem(
        name: 'ANDHRA CHILLI CHICKEN',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'BASKET CHICKEN',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'CHICKEN 65',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'CHICKEN ABU DHABI',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'CHICKEN DRUMSTICK',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'CHICKEN LOLLIPOP',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'CHICKEN MAJESTIC',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'CHICKEN MANCHURIAN',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'CHICKEN PAKODA',
        description: '',
        price: 250,
      ),
      MenuItem(
        name: 'CHICKEN SUKHA',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'CHILLI CHICKEN',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'CRISPY CHICKEN',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'DRAGON CHICKEN',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'GUNTUR CHICKEN PAKODA',
        description: '',
        price: 250,
      ),
      MenuItem(
        name: 'HONG KONG CHICKEN',
        description: '',
        price: 270,
      ),
      MenuItem(
        name: 'KAJU NUT CHICKEN',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'LEMON CHICKEN',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'PEPPER CHICKEN',
        description: '',
        price: 250,
      ),
      MenuItem(
        name: 'SCHEZWAN CHICKEN',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'SPICY CHICKEN',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'SPICY FRIED CHICKEN',
        description: '',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'CHINESE STARTER: VEG',
    items: [
      MenuItem(
        name: 'AMERICAN CORN SALT & PEPPER',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'BABY CORN 65',
        description: '',
        price: 220,
      ),
      MenuItem(
        name: 'BABY CORN CHILLI',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'BABY CORN MANCHURIAN',
        description: '',
        price: 220,
      ),
      MenuItem(
        name: 'BABY CORN SALT & PEPPER',
        description: '',
        price: 220,
      ),
      MenuItem(
        name: 'CRISPY CHILLI POTATO',
        description: '',
        price: 180,
      ),
      MenuItem(
        name: 'CRISPY VEG',
        description: '',
        price: 180,
      ),
      MenuItem(
        name: 'FRENCH FRIES',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'MUSHROOM 65',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'MUSHROOM CHILLI',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'MUSHROOM MANCHURIAN',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'MUSHROOM SALT & PEPPER',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'PANEER 65',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'PANEER CHILLI',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'PANEER MAJESTIC',
        description: '',
        price: 250,
      ),
      MenuItem(
        name: 'PANEER MANCHURIAN',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'VEG MANCHURIAN',
        description: '',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'TANDOOR & KABAB : VEG',
    items: [
      MenuItem(
        name: 'MUSHROOM TIKKA KABAB',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'PANEER ELAICHI\'S KABAB',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'PANEER KALANZI KABAB',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'PANEER MALAI TIKKA KABAB',
        description: '',
        price: 330,
      ),
      MenuItem(
        name: 'PANEER TIKKA KABAB',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'VEG HARA BHARA KABAB',
        description: '',
        price: 240,
      ),
    ],
  ),
  MenuCategory(
    name: 'TANDOOR & KABAB : NON VEG',
    items: [
      MenuItem(
        name: 'MURG AFGHANI KABAB',
        description: '',
        price: 320,
      ),
      MenuItem(
        name: 'MURG ANGARA KABAB',
        description: '',
        price: 310,
      ),
      MenuItem(
        name: 'MURG BANJARA KABAB',
        description: '',
        price: 320,
      ),
      MenuItem(
        name: 'MURG CHILLI KABAB',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'MURG CHUZA KABAB ( FULL)',
        description: '',
        price: 480,
      ),
      MenuItem(
        name: 'MURG CHUZA KABAB ( HALF )',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'MURG HARA BHARA KABAB',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'MURG HARYALI KABAB',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'MURG LAHSUNI KABAB',
        description: '',
        price: 310,
      ),
      MenuItem(
        name: 'MURG MAKHMALI KABAB',
        description: '',
        price: 350,
      ),
      MenuItem(
        name: 'MURG MALAI TIKKA KABAB',
        description: '',
        price: 350,
      ),
      MenuItem(
        name: 'MURG MASTANA KABAB',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'MURG PAHADI KABAB',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'MURG RESHMI KABAB',
        description: '',
        price: 350,
      ),
      MenuItem(
        name: 'MURG TANGADI KABAB',
        description: '',
        price: 320,
      ),
      MenuItem(
        name: 'TANDOOORI CHICKEN ( FULL )',
        description: '',
        price: 480,
      ),
      MenuItem(
        name: 'TANDOOORI CHICKEN ( HALF )',
        description: '',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'BIRYANI: NON VEG',
    items: [
      MenuItem(
        name: 'CHICKEN BIRYANI',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'CHICKEN FRY PIECE BIRYANI',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'CHICKEN LOLLIPOP BIRYANI',
        description: '',
        price: 220,
      ),
      MenuItem(
        name: 'EGG BIRYANI',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'EXTRA BIRYANI RICE',
        description: '',
        price: 100,
      ),
      MenuItem(
        name: 'GUNTUR MURG BIRYANI',
        description: '',
        price: 220,
      ),
      MenuItem(
        name: 'MURG JOINT BIRYANI',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'MUTTON BIRYANI',
        description: '',
        price: 320,
      ),
      MenuItem(
        name: 'MUTTON FRY PIECE BIRYANI',
        description: '',
        price: 380,
      ),
      MenuItem(
        name: 'PAAPI PET COMBO NON VEG BIRYANI',
        description: '',
        price: 800,
      ),
      MenuItem(
        name: 'PRAWN BIRYANI',
        description: '',
        price: 400,
      ),
      MenuItem(
        name: 'SPECIAL CHICKEN BIRYANI',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'TANDOORI MURG BIRYANI',
        description: '',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'BIRYANI: VEG',
    items: [
      MenuItem(
        name: 'GHEE RICE',
        description: '',
        price: 130,
      ),
      MenuItem(
        name: 'JEERA RICE',
        description: '',
        price: 130,
      ),
      MenuItem(
        name: 'KASHMIRI PULAO',
        description: '',
        price: 210,
      ),
      MenuItem(
        name: 'MUSHROOM BIRYANI',
        description: '',
        price: 220,
      ),
      MenuItem(
        name: 'PAAPI PET COMBO VEG BIRYANI',
        description: '',
        price: 400,
      ),
      MenuItem(
        name: 'PANEER BIRYANI',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'STEAM RICE',
        description: '',
        price: 90,
      ),
      MenuItem(
        name: 'VEG BIRYANI',
        description: '',
        price: 170,
      ),
      MenuItem(
        name: 'VEG PULAO',
        description: '',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'INDIAN BREAD',
    items: [
      MenuItem(
        name: 'BUTTER NAAN',
        description: '',
        price: 60,
      ),
      MenuItem(
        name: 'GARLIC NAAN',
        description: '',
        price: 80,
      ),
      MenuItem(
        name: 'KASHMIRI NAAN',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'MASALA KULCHA',
        description: '',
        price: 80,
      ),
      MenuItem(
        name: 'PANEER KULCHA',
        description: '',
        price: 90,
      ),
      MenuItem(
        name: 'PLAIN KULCHA',
        description: '',
        price: 70,
      ),
      MenuItem(
        name: 'PLAIN NAAN',
        description: '',
        price: 50,
      ),
      MenuItem(
        name: 'SHAHI KULCHA',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'SHAHI NAAN',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'TANDOORI BUTTER ROTI',
        description: '',
        price: 30,
      ),
      MenuItem(
        name: 'TANDOORI ROTI',
        description: '',
        price: 20,
      ),
      MenuItem(
        name: 'TAWA ROTI',
        description: '',
        price: 20,
      ),
    ],
  ),
  MenuCategory(
    name: 'MAIN COURSE: DAL',
    items: [
      MenuItem(
        name: 'BLACK DAL TADKA',
        description: '',
        price: 170,
      ),
      MenuItem(
        name: 'DAL MAKHANI',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'DAL PALAK',
        description: '',
        price: 180,
      ),
      MenuItem(
        name: 'YELLOW DAL FRY',
        description: '',
        price: 120,
      ),
      MenuItem(
        name: 'YELLOW DAL TADKA',
        description: '',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'MAIN COURSE: VEG',
    items: [
      MenuItem(
        name: 'ALOO GOBI MASALA',
        description: '',
        price: 170,
      ),
      MenuItem(
        name: 'ALOO JEERA',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'ALOO MATAR MASALA',
        description: '',
        price: 180,
      ),
      MenuItem(
        name: 'KADAI MUSHROOM',
        description: '',
        price: 210,
      ),
      MenuItem(
        name: 'KADAI VEG',
        description: '',
        price: 180,
      ),
      MenuItem(
        name: 'MALAI KOFTA',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'MATAR PANEER',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'MIX VEG',
        description: '',
        price: 190,
      ),
      MenuItem(
        name: 'MUHROOM MASALA',
        description: '',
        price: 210,
      ),
      MenuItem(
        name: 'MUSHROOM BUTTER MASALA',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'MUSHROOM HYDERABADI',
        description: '',
        price: 210,
      ),
      MenuItem(
        name: 'MUSHROOM PANEER MASALA',
        description: '',
        price: 250,
      ),
      MenuItem(
        name: 'PALAK PANEER',
        description: '',
        price: 240,
      ),
      MenuItem(
        name: 'PANEER BUTTER MASALA',
        description: '',
        price: 220,
      ),
      MenuItem(
        name: 'PANEER DO PYAZA',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'PANEER HYDERABADI',
        description: '',
        price: 250,
      ),
      MenuItem(
        name: 'PANEER KADAI',
        description: '',
        price: 230,
      ),
      MenuItem(
        name: 'PANEER TIKKA MASALA',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'PUNJABI KOFTA',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'SHAHI PANEER',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'VEG JAIPURI',
        description: '',
        price: 190,
      ),
      MenuItem(
        name: 'VEG KOFTA',
        description: '',
        price: 200,
      ),
      MenuItem(
        name: 'VEG KUNDAN MASALA',
        description: '',
        price: 210,
      ),
    ],
  ),
  MenuCategory(
    name: 'MAIN COURSE : EGG',
    items: [
      MenuItem(
        name: 'EGG CURRY',
        description: '',
        price: 130,
      ),
      MenuItem(
        name: 'EGG KEEMA CURRY',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'EGG MASALA',
        description: '',
        price: 150,
      ),
      MenuItem(
        name: 'EGG TADKA',
        description: '',
        price: 180,
      ),
    ],
  ),
  MenuCategory(
    name: 'MAIN COURSE: MUTTON',
    items: [
      MenuItem(
        name: 'MUTTON BHUNA',
        description: '',
        price: 420,
      ),
      MenuItem(
        name: 'MUTTON DAHI WALA',
        description: '',
        price: 430,
      ),
      MenuItem(
        name: 'MUTTON FRY',
        description: '',
        price: 430,
      ),
      MenuItem(
        name: 'MUTTON HYDERABADI',
        description: '',
        price: 400,
      ),
      MenuItem(
        name: 'MUTTON KASSA',
        description: '',
        price: 400,
      ),
      MenuItem(
        name: 'MUTTON KEEMA MASALA',
        description: '',
        price: 500,
      ),
      MenuItem(
        name: 'MUTTON MASALA',
        description: '',
        price: 400,
      ),
      MenuItem(
        name: 'MUTTON REZALA',
        description: '',
        price: 420,
      ),
      MenuItem(
        name: 'MUTTON ROGHAN JOSH',
        description: '',
        price: 410,
      ),
      MenuItem(
        name: 'MUTTON SUKHA',
        description: '',
        price: 420,
      ),
    ],
  ),
  MenuCategory(
    name: 'MAIN COURSE: CHICKEN',
    items: [
      MenuItem(
        name: 'ANDHRA CHICKEN CURRY',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'CHICKEN CURRY',
        description: '',
        price: 250,
      ),
      MenuItem(
        name: 'CHICKEN DO PYAZA',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'KADAI CHICKEN',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'MURG AFGHANI MASALA',
        description: '',
        price: 350,
      ),
      MenuItem(
        name: 'MURG BUTTER MASALA',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'MURG FRY',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'MURG HYDERABADI',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'MURG KEEMA FRY',
        description: '',
        price: 320,
      ),
      MenuItem(
        name: 'MURG KEEMA MASALA',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'MURG MASALA',
        description: '',
        price: 260,
      ),
      MenuItem(
        name: 'MURG MUSALLAM',
        description: '',
        price: 1000,
      ),
      MenuItem(
        name: 'MURG PATIYALA',
        description: '',
        price: 300,
      ),
      MenuItem(
        name: 'MURG PUNJABI',
        description: '',
        price: 280,
      ),
      MenuItem(
        name: 'MURG TIKKA MASALA',
        description: '',
        price: 320,
      ),
    ],
  ),
];

